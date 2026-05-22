package com.lishe.config;

import org.springframework.cache.CacheManager;
import org.springframework.cache.annotation.EnableCaching;
import org.springframework.cache.concurrent.ConcurrentMapCacheManager;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.retry.annotation.EnableRetry;

@Configuration
@EnableCaching
@EnableRetry
public class NutritionSafeguardsConfig {

    public static final String NUTRITION_ANALYSES_CACHE = "nutritionAnalyses";

    @Bean
    public CacheManager cacheManager() {
        return new ConcurrentMapCacheManager(NUTRITION_ANALYSES_CACHE);
    }
}
