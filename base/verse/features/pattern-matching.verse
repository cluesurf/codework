# Workaround: combine discrete case matching with ordered range guards.
ClassifyScore(Score : int) : string =
    case (Score):
        100 => "perfect"
        _ =>
            if (Score >= 80 and Score <= 99):
                "strong"
            else if (Score >= 60 and Score <= 79):
                "passing"
            else:
                "retry"

RunClassifyScore() : tuple(string, string, string, string) =
    (ClassifyScore(100), ClassifyScore(88), ClassifyScore(65), ClassifyScore(42))
