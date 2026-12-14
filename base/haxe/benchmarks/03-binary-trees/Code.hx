class TreeNode {
    public var left:TreeNode;
    public var right:TreeNode;

    public function new(left:TreeNode, right:TreeNode) {
        this.left = left;
        this.right = right;
    }

    public function check():Int {
        if (left == null) {
            return 1;
        }
        return 1 + left.check() + right.check();
    }
}

class Code {
    static function makeTree(depth:Int):TreeNode {
        if (depth <= 0) {
            return new TreeNode(null, null);
        }
        return new TreeNode(makeTree(depth - 1), makeTree(depth - 1));
    }

    public static function runTrees(requestedDepth:Int):String {
        var minimumDepth = 4;
        var maximumDepth = requestedDepth > minimumDepth + 2 ? requestedDepth : minimumDepth + 2;
        var stretchDepth = maximumDepth + 1;

        var buffer = new StringBuf();
        buffer.add("stretch tree of depth ");
        buffer.add(stretchDepth);
        buffer.add("\t check: ");
        buffer.add(makeTree(stretchDepth).check());
        buffer.add("\n");

        var longLivedTree = makeTree(maximumDepth);

        var depth = minimumDepth;
        while (depth <= maximumDepth) {
            var iterations = 1 << (maximumDepth - depth + minimumDepth);
            var checksum = 0;
            for (_ in 0...iterations) {
                checksum += makeTree(depth).check();
            }
            buffer.add(iterations);
            buffer.add("\t trees of depth ");
            buffer.add(depth);
            buffer.add("\t check: ");
            buffer.add(checksum);
            buffer.add("\n");
            depth += 2;
        }

        buffer.add("long lived tree of depth ");
        buffer.add(maximumDepth);
        buffer.add("\t check: ");
        buffer.add(longLivedTree.check());

        return buffer.toString();
    }
}
