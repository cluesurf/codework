namespace Code {
    function SievePrimes(limit : Int) : (Int, Int, Int) {
        if limit < 2 {
            return (0, 0, 0);
        }

        mutable isPrime = [true, size = limit + 1];
        set isPrime w/= 0 <- false;
        set isPrime w/= 1 <- false;

        mutable factor = 2;
        while factor * factor <= limit {
            if isPrime[factor] {
                mutable multiple = factor * factor;
                while multiple <= limit {
                    set isPrime w/= multiple <- false;
                    set multiple += factor;
                }
            }
            set factor += 1;
        }

        mutable count = 0;
        mutable lastPrime = 0;
        mutable total = 0;
        for candidate in 2..limit {
            if isPrime[candidate] {
                set count += 1;
                set lastPrime = candidate;
                set total += candidate;
            }
        }
        return (count, lastPrime, total);
    }
}
