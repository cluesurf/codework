module code;

import std::core::mem;

struct SieveResult
{
	ulong count;
	ulong last_prime;
	ulong sum;
}

fn SieveResult sieve_primes(long limit)
{
	if (limit < 2)
	{
		return { 0, 0, 0 };
	}

	usz n = (usz)limit;
	char[] is_prime = mem::alloc_array(char, (sz)(n + 1));
	defer mem::free(is_prime.ptr);

	for (usz i = 0; i <= n; i++)
	{
		is_prime[i] = 1;
	}
	is_prime[0] = 0;
	is_prime[1] = 0;

	for (usz p = 2; p * p <= n; p++)
	{
		if (is_prime[p] != 0)
		{
			for (usz m = p * p; m <= n; m += p)
			{
				is_prime[m] = 0;
			}
		}
	}

	ulong count = 0;
	ulong last_prime = 0;
	ulong sum = 0;

	for (usz i = 2; i <= n; i++)
	{
		if (is_prime[i] != 0)
		{
			count++;
			last_prime = (ulong)i;
			sum += (ulong)i;
		}
	}

	return { count, last_prime, sum };
}
