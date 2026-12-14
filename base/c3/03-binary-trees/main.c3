module main;

import std::io;
import std::core::mem;

struct Node
{
	Node* left;
	Node* right;
}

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

fn Node* make_tree(int depth)
{
	Node* node = mem::new(Node);
	if (depth == 0)
	{
		node.left = null;
		node.right = null;
	}
	else
	{
		node.left = make_tree(depth - 1);
		node.right = make_tree(depth - 1);
	}
	return node;
}

fn ulong check_tree(Node* node)
{
	if (node.left == null) return 1;
	return 1 + check_tree(node.left) + check_tree(node.right);
}

fn void free_tree(Node* node)
{
	if (node == null) return;
	free_tree(node.left);
	free_tree(node.right);
	mem::free(node);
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

	Node* stretch = make_tree(stretch_depth);
	io::printfn("stretch tree of depth %d\t check: %d", stretch_depth, check_tree(stretch));
	free_tree(stretch);

	Node* long_lived = make_tree(effective_max);

	for (int depth = min_depth; depth <= effective_max; depth += 2)
	{
		ulong iterations = 1u64 << (ulong)(effective_max - depth + min_depth);
		ulong total = 0;
		for (ulong i = 0; i < iterations; i++)
		{
			Node* tree = make_tree(depth);
			total += check_tree(tree);
			free_tree(tree);
		}
		io::printfn("%d\t trees of depth %d\t check: %d", iterations, depth, total);
	}

	io::printfn("long lived tree of depth %d\t check: %d", effective_max, check_tree(long_lived));
	free_tree(long_lived);
	return 0;
}
