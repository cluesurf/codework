def classifyScore(score :int) :String {
    return switch (score) {
        match ==100 { "perfect" }
        match s ? (s >= 80 && s <= 99) { "strong" }
        match s ? (s >= 60 && s <= 79) { "passing" }
        match _ { "retry" }
    }
}

println([classifyScore(100), classifyScore(88), classifyScore(65), classifyScore(42)])
