sieve_result := struct:
    Count : int = 0
    LastPrime : int = 0
    Total : int = 0

SievePrimes(Limit : int) : sieve_result =
    if (Limit < 2):
        return sieve_result{}

    var Composite : []logic = for (Index := 0..Limit): false
    if (set Composite[0] = true) {}
    if (set Composite[1] = true) {}

    var Factor : int = 2
    loop:
        if (Factor * Factor > Limit):
            break
        if (not Composite[Factor]?):
            var Multiple : int = Factor * Factor
            loop:
                if (Multiple > Limit):
                    break
                if (set Composite[Multiple] = true) {}
                set Multiple += Factor
        set Factor += 1

    var Count : int = 0
    var LastPrime : int = 0
    var Total : int = 0
    for (Candidate := 2..Limit):
        if (not Composite[Candidate]?):
            set Count += 1
            set LastPrime = Candidate
            set Total += Candidate

    sieve_result{Count := Count, LastPrime := LastPrime, Total := Total}
