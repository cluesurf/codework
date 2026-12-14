grammar ClassifyScore;

classifyScore[int score] returns [String label]
    : { $score == 100 }? EOF                { $label = "perfect"; }
    | { $score >= 80 && $score <= 99 }? EOF { $label = "strong"; }
    | { $score >= 60 && $score <= 79 }? EOF { $label = "passing"; }
    | EOF                                   { $label = "retry"; }
    ;
