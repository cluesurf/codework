rule CountedSquareCheck
{
    condition:
        // Bounded counted loop over 1..5 verifying each square term
        for all i in (1..5) : ( i * i <= 25 ) and
        (1*1 + 2*2 + 3*3 + 4*4 + 5*5 == 55)
}
