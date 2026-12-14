Object subclass: PrimeSieve [
    PrimeSieve class >> sieve: limit [
        | isPrime p m count lastPrime sum i |
        limit < 2 ifTrue: [
            ^Array with: 0 with: 0 with: 0
        ].

        isPrime := ByteArray new: limit withAll: 1.
        isPrime at: 1 put: 0.

        p := 2.
        [ p * p <= limit ] whileTrue: [
            (isPrime at: p) = 1 ifTrue: [
                m := p * p.
                [ m <= limit ] whileTrue: [
                    isPrime at: m put: 0.
                    m := m + p.
                ].
            ].
            p := p + 1.
        ].

        count := 0.
        lastPrime := 0.
        sum := 0.
        i := 2.
        [ i <= limit ] whileTrue: [
            (isPrime at: i) = 1 ifTrue: [
                count := count + 1.
                lastPrime := i.
                sum := sum + i.
            ].
            i := i + 1.
        ].

        ^Array with: count with: lastPrime with: sum
    ]
]
