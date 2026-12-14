rule SigilInspection
{
    meta:
        active = 1
    strings:
        $score = "score"
    condition:
        // $score tests presence, #score counts hits, @score[1] gives offset, !score[1] gives length
        $score and (#score + !score[1] > 2) and @score[1] >= 0
}
