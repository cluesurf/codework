module main;

import std::io;
import code;

fn int parse_int(String s)
{
	if (s.len == 0) return 0;
	usz i = 0;
	bool neg = false;
	if (s[0] == '-')
	{
		neg = true;
		i = 1;
	}
	int val = 0;
	while (i < s.len && s[i] >= '0' && s[i] <= '9')
	{
		val = val * 10 + (int)(s[i] - '0');
		i++;
	}
	return neg ? -val : val;
}

fn int main(String[] args)
{
	int min_depth = 4;
	int requested = 14;
	if (args.len > 1)
	{
		requested = parse_int(args[1]);
	}

	int effective_max = requested < (min_depth + 2) ? (min_depth + 2) : requested;
	int stretch_depth = effective_max + 1;

	Node* stretch = code::make_tree(stretch_depth);
	io::printfn("stretch tree of depth %d\t check: %d", stretch_depth, code::check_tree(stretch));
	code::free_tree(stretch);

	Node* long_lived = code::make_tree(effective_max);

	for (int depth = min_depth; depth <= effective_max; depth += 2)
	{
		ulong iterations = 1u64 << (ulong)(effective_max - depth + min_depth);
		ulong total = code::run_depth(depth, iterations);
		io::printfn("%d\t trees of depth %d\t check: %d", iterations, depth, total);
	}

	io::printfn("long lived tree of depth %d\t check: %d", effective_max, code::check_tree(long_lived));
	code::free_tree(long_lived);
	return 0;
}
