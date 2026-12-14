module code;

import std::core::mem;

struct Node
{
	Node* left;
	Node* right;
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

fn ulong run_depth(int depth, ulong iterations)
{
	ulong total = 0;
	for (ulong i = 0; i < iterations; i++)
	{
		Node* tree = make_tree(depth);
		total += check_tree(tree);
		free_tree(tree);
	}
	return total;
}
