package main

type treeNode struct {
	left  *treeNode
	right *treeNode
}

func makeTree(depth int) *treeNode {
	if depth == 0 {
		return &treeNode{}
	}
	return &treeNode{
		left:  makeTree(depth - 1),
		right: makeTree(depth - 1),
	}
}

func checkTree(node *treeNode) int {
	if node.left == nil || node.right == nil {
		return 1
	}
	return 1 + checkTree(node.left) + checkTree(node.right)
}
