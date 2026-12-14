module [sieve_primes]

sieve_primes : U64 -> (U64, U64, U64)
sieve_primes = |limit| {
    if limit < 2 {
        (0, 0, 0)
    } else {
        var $is_prime = List.repeat(1u8, limit + 1)
        $is_prime = List.set($is_prime, 0, 0)
        $is_prime = List.set($is_prime, 1, 0)

        var $p = 2
        while $p * $p <= limit {
            if Result.with_default(List.get($is_prime, $p), 0) == 1 {
                var $m = $p * $p
                while $m <= limit {
                    $is_prime = List.set($is_prime, $m, 0)
                    $m = $m + $p
                }
            }
            $p = $p + 1
        }

        var $count : U64 = 0
        var $last_prime : U64 = 0
        var $sum : U64 = 0
        var $i : U64 = 2
        while $i <= limit {
            if Result.with_default(List.get($is_prime, $i), 0) == 1 {
                $count = $count + 1
                $last_prime = $i
                $sum = $sum + $i
            }
            $i = $i + 1
        }

        ($count, $last_prime, $sum)
    }
}
