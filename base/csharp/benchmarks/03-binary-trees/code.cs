using System.Text;

sealed class TreeNode(TreeNode? left, TreeNode? right)
{
    public static TreeNode Make(int depth) =>
        depth <= 0 ? new TreeNode(null, null) : new TreeNode(Make(depth - 1), Make(depth - 1));

    public int Check() => left is null ? 1 : 1 + left.Check() + right!.Check();
}

static class Code
{
    public static string RunTrees(int requestedDepth)
    {
        const int minDepth = 4;
        int maxDepth = Math.Max(minDepth + 2, requestedDepth);
        int stretchDepth = maxDepth + 1;

        var sb = new StringBuilder();
        sb.Append("stretch tree of depth ").Append(stretchDepth)
          .Append("\t check: ").Append(TreeNode.Make(stretchDepth).Check()).Append('\n');

        var longLivedTree = TreeNode.Make(maxDepth);

        for (int depth = minDepth; depth <= maxDepth; depth += 2)
        {
            int iterations = 1 << (maxDepth - depth + minDepth);
            int check = 0;
            for (int i = 0; i < iterations; i++)
            {
                check += TreeNode.Make(depth).Check();
            }
            sb.Append(iterations).Append("\t trees of depth ").Append(depth)
              .Append("\t check: ").Append(check).Append('\n');
        }

        sb.Append("long lived tree of depth ").Append(maxDepth)
          .Append("\t check: ").Append(longLivedTree.Check());

        return sb.ToString();
    }
}
