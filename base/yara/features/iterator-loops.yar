rule WordCollectionIteration
{
    strings:
        $w1 = "ant"
        $w2 = "bear"
        $w3 = "cat"
    condition:
        // Iterates lazily over the string tuple and checks each matched length
        for all s in ($w1, $w2, $w3) : ( s ) and
        (!w1[1] + !w2[1] + !w3[1] == 10)
}
