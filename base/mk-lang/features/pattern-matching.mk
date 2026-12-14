ClassifyScore(score: int): str {
    return match score {
        100 { "perfect" }
        80..100 { "strong" }
        60..80 { "passing" }
        _ { "retry" }
    }
}

export Main(sys: &System): WriteError!void {
    for score in [100, 88, 65, 42] {
        label := ClassifyScore(score)
        try sys.Print("{score}: {label}\n", (score, label))
    }
}
