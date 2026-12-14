// If() evaluates only the matching branch and returns its value directly
classify(temp: Number): Text =
    With(
        {
            tier: If(
                temp >= 30, "hot",
                temp >= 15, "mild",
                "cold"
            )
        },
        tier
    );

hotTier = classify(32);  // "hot"
mildTier = classify(20); // "mild"
coldTier = classify(5);  // "cold"
