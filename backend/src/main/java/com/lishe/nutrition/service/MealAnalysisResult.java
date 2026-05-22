package com.lishe.nutrition.service;

import com.lishe.nutrition.api.response.NutrientSummary;
import lombok.AllArgsConstructor;
import lombok.Getter;

import java.io.Serializable;

@Getter
@AllArgsConstructor
public class MealAnalysisResult implements Serializable {

    private final String mealDescription;
    private final NutrientSummary nutrients;
    private final String summarySw;

    public static MealAnalysisResult fallback(String mealDescription) {
        return new MealAnalysisResult(
                mealDescription,
                new NutrientSummary(0, 0, 0, 0, 0, 0, 0, 0),
                "Huduma ya uchambuzi haipatikani kwa sasa. Tafadhali jaribu tena baadaye."
        );
    }
}
