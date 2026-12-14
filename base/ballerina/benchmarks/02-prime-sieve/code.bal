public function sievePrimes(int limit) returns [int, int, int] {
    if limit < 2 {
        return [0, 0, 0];
    }

    boolean[] composite = [];
    composite.setLength(limit + 1);
    composite[0] = true;
    composite[1] = true;

    int factor = 2;
    while factor * factor <= limit {
        if !composite[factor] {
            int multiple = factor * factor;
            while multiple <= limit {
                composite[multiple] = true;
                multiple += factor;
            }
        }
        factor += 1;
    }

    int count = 0;
    int lastPrime = 0;
    int total = 0;
    int candidate = 2;
    while candidate <= limit {
        if !composite[candidate] {
            count += 1;
            lastPrime = candidate;
            total += candidate;
        }
        candidate += 1;
    }

    return [count, lastPrime, total];
}
