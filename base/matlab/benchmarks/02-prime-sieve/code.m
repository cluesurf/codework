classdef code
    methods (Static)
        function [count, last_prime, total] = sieve_primes(limit)
            if limit < 2
                count = uint64(0);
                last_prime = uint64(0);
                total = uint64(0);
                return;
            end

            is_prime = true(1, limit + 1);
            is_prime(1) = false;
            is_prime(2) = false;

            p = 2;
            while p * p <= limit
                if is_prime(p + 1)
                    is_prime((p * p + 1):p:(limit + 1)) = false;
                end
                p = p + 1;
            end

            primes = uint64(find(is_prime) - 1);
            count = uint64(numel(primes));
            last_prime = primes(end);
            total = sum(primes, 'native');
        end
    end
end
