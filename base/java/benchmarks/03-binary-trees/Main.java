public class Main {
    private static final class TreeNode {
        final TreeNode left;
        final TreeNode right;

        TreeNode(TreeNode left, TreeNode right) {
            this.left = left;
            this.right = right;
        }

        int check() {
            if (left == null) {
                return 1;
            }
            return 1 + left.check() + right.check();
        }
    }

    private static TreeNode makeTree(int depth) {
        if (depth <= 0) {
            return new TreeNode(null, null);
        }
        return new TreeNode(makeTree(depth - 1), makeTree(depth - 1));
    }

    public static void main(String[] args) {
        if (args.length < 1) {
            System.err.println("Usage: java Main <max_depth>");
            System.exit(1);
        }

        int minDepth = 4;
        int requestedDepth = Integer.parseInt(args[0]);
        int maxDepth = Math.max(minDepth + 2, requestedDepth);
        int stretchDepth = maxDepth + 1;

        StringBuilder sb = new StringBuilder();
        sb.append("stretch tree of depth ").append(stretchDepth)
          .append("\t check: ").append(makeTree(stretchDepth).check()).append('\n');

        TreeNode longLivedTree = makeTree(maxDepth);

        for (int depth = minDepth; depth <= maxDepth; depth += 2) {
            int iterations = 1 << (maxDepth - depth + minDepth);
            int check = 0;
            for (int i = 0; i < iterations; i++) {
                check += makeTree(depth).check();
            }
            sb.append(iterations).append("\t trees of depth ").append(depth)
              .append("\t check: ").append(check).append('\n');
        }

        sb.append("long lived tree of depth ").append(maxDepth)
          .append("\t check: ").append(longLivedTree.check());

        System.out.println(sb.toString());
    }
}
