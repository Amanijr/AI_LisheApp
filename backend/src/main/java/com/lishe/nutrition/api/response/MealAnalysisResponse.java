package com.lishe.nutrition.api.response;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public class MealAnalysisResponse {

    @JsonProperty("meal_description")
    private final String mealDescription;

    @JsonProperty("nutrients")
    private final NutrientSummary nutrients;

    @JsonProperty("summary_sw")
    private final String summarySw;
}
