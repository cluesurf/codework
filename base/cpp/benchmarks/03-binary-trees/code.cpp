#include <cstdint>
#include <memory>

struct TreeNode {
    std::unique_ptr<TreeNode> left;
    std::unique_ptr<TreeNode> right;
};

static std::unique_ptr<TreeNode> makeTree(int depth) {
    auto node = std::make_unique<TreeNode>();
    if (depth > 0) {
        node->left = makeTree(depth - 1);
        node->right = makeTree(depth - 1);
    }
    return node;
}

static int64_t checkTree(const TreeNode* node) {
    if (!node->left || !node->right) {
        return 1;
    }
    return 1 + checkTree(node->left.get()) + checkTree(node->right.get());
}
