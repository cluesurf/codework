module main;

import std::io;
import std::core::mem;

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

	if (limit < 2)
	{
		io::printn("0 0 0");
		return 0;
	}

	usz n = (usz)limit;
	char[] is_prime = mem::alloc_array(char, n + 1);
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

	io::printfn("%d %d %d", count, last_prime, sum);
	return 0;
}
