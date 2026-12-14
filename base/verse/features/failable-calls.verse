FindScore(Scores : [string]int, Key : string)<decides><transacts> : int =
    Scores[Key]

LookupScores() : tuple(int, int) =
    Scores : [string]int = map{"ada" => 95, "lin" => 88}
    AdaScore := if (Value := FindScore[Scores, "ada"]) then Value else -1
    MissingScore := if (Value := FindScore[Scores, "missing"]) then Value else -1
    (AdaScore, MissingScore)
