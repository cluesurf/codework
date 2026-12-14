module StructuralEq

data TreeNode = item(str label, list[int] children);

bool equalByValue() {
    TreeNode left = item("a", [1, 2]);
    TreeNode right = item("a", [1, 2]);
    return left == right;
}
