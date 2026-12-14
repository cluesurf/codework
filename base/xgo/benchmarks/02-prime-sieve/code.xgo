package main

func sievePrimes(limit int) (int, int, int64) {
	if limit < 2 {
		return 0, 0, 0
	}

	isPrime := make([]byte, limit+1)
	for i := 2; i <= limit; i++ {
		isPrime[i] = 1
	}

	for p := 2; p*p <= limit; p++ {
		if isPrime[p] == 1 {
			for m := p * p; m <= limit; m += p {
				isPrime[m] = 0
			}
		}
	}

	count := 0
	lastPrime := 0
	var sum int64
	for i := 2; i <= limit; i++ {
		if isPrime[i] == 1 {
			count++
			lastPrime = i
			sum += int64(i)
		}
	}

	return count, lastPrime, sum
}
