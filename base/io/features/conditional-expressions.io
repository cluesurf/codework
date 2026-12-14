classify := method(temperature,
    tier := if(temperature >= 30, "hot",
        if(temperature >= 15, "mild", "cold")
    )
    tier
)

classify(32) println // hot
classify(20) println // mild
classify(5) println  // cold
