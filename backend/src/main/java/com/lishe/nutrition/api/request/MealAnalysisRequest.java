package com.lishe.nutrition.api.request;

import com.fasterxml.jackson.annotation.JsonAlias;
import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class MealAnalysisRequest {

    @JsonProperty("meal_description")
    @JsonAlias("mealDescription")
    @NotBlank(message = "mealDescription is required")
    @Size(max = 500, message = "mealDescription must not exceed 500 characters")
    private String mealDescription;
}
