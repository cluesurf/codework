// Binary trees benchmark in Salesforce Apex
public with sharing class CodeworkBinaryTrees {
    public class TreeNode {
        public TreeNode leftChild;
        public TreeNode rightChild;

        public TreeNode(TreeNode leftChild, TreeNode rightChild) {
            this.leftChild = leftChild;
            this.rightChild = rightChild;
        }
    }

    public static TreeNode makeTree(Integer depth) {
        if (depth <= 0) {
            return new TreeNode(null, null);
        }
        return new TreeNode(makeTree(depth - 1), makeTree(depth - 1));
    }

    public static Long checkTree(TreeNode node) {
        if (node.leftChild == null) {
            return 1L;
        }
        return 1L + checkTree(node.leftChild) + checkTree(node.rightChild);
    }

    public static List<String> runBinaryTrees(Integer maxDepth) {
        Integer minDepth = 4;
        Integer effectiveMax = Math.max(minDepth + 2, maxDepth);
        Integer stretchDepth = effectiveMax + 1;
        List<String> lines = new List<String>();

        TreeNode stretchTree = makeTree(stretchDepth);
        lines.add('stretch tree of depth ' + stretchDepth + '\t check: ' + checkTree(stretchTree));
        stretchTree = null;

        TreeNode longLived = makeTree(effectiveMax);
        for (Integer depth = minDepth; depth <= effectiveMax; depth += 2) {
            Integer treeCount = 1 << (effectiveMax - depth + minDepth);
            Long total = 0L;
            for (Integer i = 0; i < treeCount; i++) {
                total += checkTree(makeTree(depth));
            }
            lines.add(treeCount + '\t trees of depth ' + depth + '\t check: ' + total);
        }

        lines.add('long lived tree of depth ' + effectiveMax + '\t check: ' + checkTree(longLived));
        return lines;
    }
}
