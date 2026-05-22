package com.lishe.nutrition.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.lishe.administration.api.response.GenericRestResponse;
import com.lishe.administration.domain.UserAccount;
import com.lishe.administration.domain.UserHealthProfileRecord;
import com.lishe.administration.repository.UserAccountRepository;
import com.lishe.administration.repository.UserHealthProfileRecordRepository;
import com.lishe.config.NutritionSafeguardsConfig;
import com.lishe.food.domain.Food;
import com.lishe.food.domain.FoodRegionAvailability;
import com.lishe.food.repository.FoodRegionAvailabilityRepository;
import com.lishe.nutrition.api.response.MealAnalysisResponse;
import com.lishe.nutrition.api.response.NutritionCategoryItemResponse;
import com.lishe.nutrition.api.response.NutritionContentItemResponse;
import com.lishe.nutrition.api.response.NutritionFoodItemResponse;
import com.lishe.nutrition.api.response.NutrientSummary;
import com.lishe.nutrition.domain.NutritionCategory;
import com.lishe.nutrition.domain.NutritionContent;
import com.lishe.nutrition.repository.NutritionCategoryRepository;
import com.lishe.nutrition.repository.NutritionContentRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.context.annotation.Lazy;
import org.springframework.retry.annotation.Backoff;
import org.springframework.retry.annotation.Recover;
import org.springframework.retry.annotation.Retryable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
@Slf4j
public class NutritionService {

    private static final String MEAL_ANALYSIS_PROMPT = """
            You are a Tanzanian TFNC-aligned nutrition analyst.
            Given a meal description (Swahili or English), estimate total nutrients for a typical single serving.
            Respond ONLY with compact JSON (no markdown):
            {"total_kcal":0,"total_protein":0,"total_carbs":0,"total_fat":0,"total_fibre":0,"total_iron":0,"total_calcium":0,"total_vitamin_a":0,"summary_sw":"..."}
            Meal description: %s
            """;

    private final NutritionCategoryRepository nutritionCategoryRepository;
    private final NutritionContentRepository nutritionContentRepository;
    private final FoodRegionAvailabilityRepository foodRegionAvailabilityRepository;
    private final UserAccountRepository userAccountRepository;
    private final UserHealthProfileRecordRepository profileRepository;
    private final ChatClient chatClient;
    private final ObjectMapper objectMapper;
    private NutritionService self;

    public NutritionService(
            NutritionCategoryRepository nutritionCategoryRepository,
            NutritionContentRepository nutritionContentRepository,
            FoodRegionAvailabilityRepository foodRegionAvailabilityRepository,
            UserAccountRepository userAccountRepository,
            UserHealthProfileRecordRepository profileRepository,
            ChatClient.Builder chatClientBuilder,
            ObjectMapper objectMapper
    ) {
        this.nutritionCategoryRepository = nutritionCategoryRepository;
        this.nutritionContentRepository = nutritionContentRepository;
        this.foodRegionAvailabilityRepository = foodRegionAvailabilityRepository;
        this.userAccountRepository = userAccountRepository;
        this.profileRepository = profileRepository;
        this.chatClient = chatClientBuilder.build();
        this.objectMapper = objectMapper;
    }

    @Autowired
    public void setSelf(@Lazy NutritionService self) {
        this.self = self;
    }

    @Transactional(readOnly = true)
    public GenericRestResponse<MealAnalysisResponse> analyzeMealDescription(String mealDescription) {
        String normalized = mealDescription == null ? "" : mealDescription.trim();
        MealAnalysisResult result = self.analyzeMeal(normalized);
        MealAnalysisResponse payload = new MealAnalysisResponse(
                result.getMealDescription(),
                result.getNutrients(),
                result.getSummarySw()
        );
        return response("200", "Meal analyzed successfully", payload);
    }

    @Cacheable(
            cacheNames = NutritionSafeguardsConfig.NUTRITION_ANALYSES_CACHE,
            key = "#mealDescription.toLowerCase().trim()"
    )
    public MealAnalysisResult analyzeMeal(String mealDescription) {
        return self.invokeModelAnalysis(mealDescription);
    }

    @Retryable(
            retryFor = {Exception.class},
            maxAttempts = 3,
            backoff = @Backoff(delay = 2000, multiplier = 2.0)
    )
    public MealAnalysisResult invokeModelAnalysis(String mealDescription) {
        String prompt = MEAL_ANALYSIS_PROMPT.formatted(mealDescription);
        String raw = chatClient.prompt().user(prompt).call().content();
        return parseMealAnalysis(mealDescription, raw);
    }

    @Recover
    public MealAnalysisResult recoverMealAnalysis(Exception ex, String mealDescription) {
        log.error("Meal analysis failed after retries for [{}]: {}", mealDescription, ex.getMessage());
        return MealAnalysisResult.fallback(mealDescription);
    }

    @Transactional(readOnly = true)
    public GenericRestResponse<List<NutritionCategoryItemResponse>> getCategories() {
        List<NutritionCategoryItemResponse> categories = nutritionCategoryRepository.findAll().stream()
                .map(this::toCategoryResponse)
                .toList();

        return response("200", "Nutrition categories fetched", categories);
    }

    @Transactional(readOnly = true)
    public GenericRestResponse<List<NutritionContentItemResponse>> getContent(
            String authenticatedEmail,
            UUID categoryId,
            String region
    ) {
        UserAccount user = userAccountRepository.findByEmail(authenticatedEmail.toLowerCase(Locale.ROOT))
                .orElseThrow(() -> new IllegalArgumentException("Authenticated user not found"));

        UserHealthProfileRecord profile = profileRepository.findByUser(user)
                .orElseThrow(() -> new IllegalArgumentException("Health profile not found"));

        List<NutritionContent> base = nutritionContentRepository.searchByCategoryAndRegion(categoryId, normalize(region));

        String nutritionGroup = normalize(profile.getNutritionGroup());
        List<NutritionContent> filtered = base.stream()
                .filter(content -> isRelevantToNutritionGroup(content, nutritionGroup))
                .toList();

        List<NutritionContentItemResponse> payload = filtered.stream()
                .map(this::toContentResponse)
                .toList();

        return response("200", "Nutrition content fetched", payload);
    }

    @Transactional(readOnly = true)
    public GenericRestResponse<List<NutritionFoodItemResponse>> getFoodsByRegion(UUID regionId) {
        List<NutritionFoodItemResponse> foods = foodRegionAvailabilityRepository.findByRegionRegionId(regionId).stream()
                .map(this::toFoodResponse)
                .collect(Collectors.toList());

        return response("200", "Regional foods fetched", foods);
    }

    private MealAnalysisResult parseMealAnalysis(String mealDescription, String rawResponse) {
        try {
            String json = sanitizeJson(rawResponse);
            if (json.isBlank()) {
                return MealAnalysisResult.fallback(mealDescription);
            }

            JsonNode node = objectMapper.readTree(json);
            NutrientSummary nutrients = new NutrientSummary(
                    readDouble(node, "total_kcal"),
                    readDouble(node, "total_protein"),
                    readDouble(node, "total_carbs"),
                    readDouble(node, "total_fat"),
                    readDouble(node, "total_fibre"),
                    readDouble(node, "total_iron"),
                    readDouble(node, "total_calcium"),
                    readDouble(node, "total_vitamin_a")
            );
            String summary = node.path("summary_sw").asText(
                    "Uchambuzi wa lishe umekamilika kwa: " + mealDescription
            );
            return new MealAnalysisResult(mealDescription, nutrients, summary.trim());
        } catch (Exception ex) {
            log.warn("Unable to parse meal analysis JSON; using fallback. Reason: {}", ex.getMessage());
            return MealAnalysisResult.fallback(mealDescription);
        }
    }

    private double readDouble(JsonNode node, String field) {
        return node.path(field).asDouble(0.0);
    }

    private String sanitizeJson(String response) {
        if (response == null) {
            return "";
        }
        String trimmed = response.trim();
        int start = trimmed.indexOf('{');
        int end = trimmed.lastIndexOf('}');
        if (start >= 0 && end > start) {
            return trimmed.substring(start, end + 1);
        }
        return trimmed;
    }

    private NutritionCategoryItemResponse toCategoryResponse(NutritionCategory category) {
        return new NutritionCategoryItemResponse(
                category.getCategoryId().toString(),
                category.getCategoryName(),
                category.getDescription()
        );
    }

    private NutritionContentItemResponse toContentResponse(NutritionContent content) {
        return new NutritionContentItemResponse(
                content.getContentId().toString(),
                content.getNutritionCategory().getCategoryId().toString(),
                content.getNutritionCategory().getCategoryName(),
                content.getTitle(),
                content.getBody(),
                content.getRegion(),
                content.getCreatedBy(),
                content.getCreatedAt() == null ? null : content.getCreatedAt().toString(),
                content.getUpdatedAt() == null ? null : content.getUpdatedAt().toString()
        );
    }

    private NutritionFoodItemResponse toFoodResponse(FoodRegionAvailability availability) {
        Food food = availability.getFood();
        return new NutritionFoodItemResponse(
                food.getFoodId().toString(),
                food.getFoodNameEn(),
                food.getFoodNameSw(),
                food.getFoodGroup(),
                food.getCaloriesPer100g(),
                food.getProteinG(),
                food.getCarbsG(),
                food.getFatG(),
                food.getFibreG(),
                food.getIronMg(),
                food.getCalciumMg(),
                food.getVitaminAMcg(),
                food.getPreparationNotes(),
                availability.getSeason(),
                availability.getAvailabilityLevel(),
                availability.getIsStaple(),
                availability.getLocalName()
        );
    }

    private boolean isRelevantToNutritionGroup(NutritionContent content, String nutritionGroup) {
        if (nutritionGroup == null || nutritionGroup.isBlank()) {
            return true;
        }

        String haystack = String.join(" ",
                normalize(content.getTitle()),
                normalize(content.getBody()),
                normalize(content.getRegion())
        );

        String normalizedGroup = nutritionGroup.toLowerCase(Locale.ROOT).replace('_', ' ');
        if (haystack.contains(normalizedGroup)) {
            return true;
        }

        return Arrays.stream(normalizedGroup.split("\\s+"))
                .filter(token -> token.length() > 3)
                .anyMatch(haystack::contains);
    }

    private String normalize(String value) {
        return value == null ? "" : value.trim();
    }

    private <T> GenericRestResponse<T> response(String statusCode, String message, T data) {
        return new GenericRestResponse<>(
                LocalDateTime.now().toString(),
                statusCode,
                message,
                data
        );
    }
}
