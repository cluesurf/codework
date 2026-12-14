let positiveRatio numerator denominator =
    assert (denominator > 0)
    numerator / denominator

printfn "%d" (positiveRatio 10 2)
