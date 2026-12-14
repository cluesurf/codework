LookupUpdatedScore(Key : string) : int =
    var Scores : [string]int = map{"ada" => 95, "lin" => 88, "sam" => 91}
    if (set Scores["lin"] = 92) {}
    Scores[Key] or 0

RunAssociativeArrays() : tuple(int, int) =
    (LookupUpdatedScore("lin"), LookupUpdatedScore("ada"))
