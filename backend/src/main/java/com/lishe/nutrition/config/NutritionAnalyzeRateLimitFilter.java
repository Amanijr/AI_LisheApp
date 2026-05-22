package com.lishe.nutrition.config;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.lishe.administration.api.response.GenericRestResponse;
import io.github.bucket4j.Bandwidth;
import io.github.bucket4j.Bucket;
import io.github.bucket4j.Refill;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.time.Duration;
import java.time.LocalDateTime;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * In-memory Bucket4j throttle for meal text analysis (5 requests / minute per user or IP).
 */
@Component
@RequiredArgsConstructor
public class NutritionAnalyzeRateLimitFilter extends OncePerRequestFilter {

    private static final int REQUESTS_PER_MINUTE = 5;
    private static final String ANALYZE_PATH = "/v1/nutrition/analyze";
    private static final String LEGACY_ANALYZE_PATH = "/api/v1/nutrition/analyze";

    private final ObjectMapper objectMapper;
    private final Map<String, Bucket> buckets = new ConcurrentHashMap<>();

    @Override
    protected boolean shouldNotFilter(HttpServletRequest request) {
        String path = request.getRequestURI();
        return !ANALYZE_PATH.equals(path) && !LEGACY_ANALYZE_PATH.equals(path);
    }

    @Override
    protected void doFilterInternal(
            HttpServletRequest request,
            HttpServletResponse response,
            FilterChain filterChain
    ) throws ServletException, IOException {
        String key = resolveRateLimitKey(request);
        Bucket bucket = buckets.computeIfAbsent(key, ignored -> newBucket());

        if (!bucket.tryConsume(1)) {
            writeTooManyRequests(response);
            return;
        }

        response.setHeader("X-Rate-Limit-Remaining", String.valueOf(bucket.getAvailableTokens()));
        filterChain.doFilter(request, response);
    }

    private Bucket newBucket() {
        Bandwidth limit = Bandwidth.classic(
                REQUESTS_PER_MINUTE,
                Refill.greedy(REQUESTS_PER_MINUTE, Duration.ofMinutes(1))
        );
        return Bucket.builder().addLimit(limit).build();
    }

    private String resolveRateLimitKey(HttpServletRequest request) {
        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        if (authentication != null
                && authentication.isAuthenticated()
                && authentication.getName() != null
                && !"anonymousUser".equals(authentication.getName())) {
            return "user:" + authentication.getName();
        }

        String forwarded = request.getHeader("X-Forwarded-For");
        if (forwarded != null && !forwarded.isBlank()) {
            return "ip:" + forwarded.split(",")[0].trim();
        }
        return "ip:" + request.getRemoteAddr();
    }

    private void writeTooManyRequests(HttpServletResponse response) throws IOException {
        response.setStatus(HttpStatus.TOO_MANY_REQUESTS.value());
        response.setContentType(MediaType.APPLICATION_JSON_VALUE);

        GenericRestResponse<Void> body = new GenericRestResponse<>(
                LocalDateTime.now().toString(),
                "429",
                "Rate limit exceeded. Maximum 5 meal analyses per minute.",
                null
        );
        objectMapper.writeValue(response.getOutputStream(), body);
    }
}
