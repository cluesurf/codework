UpdateScore(): int {
    var score := 10
    score = score + 15
    score = 40
    return score
}

export Main(sys: &System): WriteError!void {
    final_score := UpdateScore()
    try sys.Print("{final_score}\n", (final_score))
}
