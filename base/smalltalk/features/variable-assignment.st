Object subclass: ScoreTracker [
    ScoreTracker class >> computeScore [
        | score |
        score := 10.
        score := score + 15.
        score := 40.
        ^score
    ]
]

Eval [
    Transcript show: ScoreTracker computeScore printString; cr.
]
