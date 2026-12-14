module main;

import std::io;
import code;

fn long parse_long(String s)
{
	if (s.len == 0) return 0;
	usz i = 0;
	bool neg = false;
	if (s[0] == '-')
	{
		neg = true;
		i = 1;
	}
	else if (s[0] == '+')
	{
		i = 1;
	}
	long val = 0;
	while (i < s.len && s[i] >= '0' && s[i] <= '9')
	{
		val = val * 10 + (long)(s[i] - '0');
		i++;
	}
	return neg ? -val : val;
}

fn int main(String[] args)
{
	long limit = 1000000;
	if (args.len > 1)
	{
		limit = parse_long(args[1]);
	}

	SieveResult res = code::sieve_primes(limit);
	io::printfn("%d %d %d", res.count, res.last_prime, res.sum);
	return 0;
}
