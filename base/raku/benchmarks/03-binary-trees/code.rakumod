unit module code;

class TreeNode {
    has TreeNode $.left;
    has TreeNode $.right;
}

sub make-tree(Int:D $depth --> TreeNode) is export {
    return TreeNode.new if $depth <= 0;
    TreeNode.new(
        left  => make-tree($depth - 1),
        right => make-tree($depth - 1),
    )
}

sub check-tree(TreeNode:D $node --> Int) is export {
    return 1 unless $node.left.defined;
    1 + check-tree($node.left) + check-tree($node.right)
}

sub run-binary-trees(Int:D $requested-max-depth) is export {
    my $minimum-depth = 4;
    my $effective-max = max($minimum-depth + 2, $requested-max-depth);
    my $stretch-depth = $effective-max + 1;
    my @lines;

    @lines.push("stretch tree of depth $stretch-depth\t check: " ~ check-tree(make-tree($stretch-depth)));
    my $long-lived = make-tree($effective-max);

    my $depth = $minimum-depth;
    while $depth <= $effective-max {
        my $iterations = 1 +< ($effective-max - $depth + $minimum-depth);
        my $total = 0;
        for ^$iterations {
            $total += check-tree(make-tree($depth));
        }
        @lines.push("$iterations\t trees of depth $depth\t check: $total");
        $depth += 2;
    }

    @lines.push("long lived tree of depth $effective-max\t check: " ~ check-tree($long-lived));
    @lines
}
