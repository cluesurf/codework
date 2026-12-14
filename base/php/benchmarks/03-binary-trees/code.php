<?php
final class Node {
    public ?Node $left;
    public ?Node $right;

    public function __construct(?Node $left = null, ?Node $right = null) {
        $this->left = $left;
        $this->right = $right;
    }
}

function makeTree(int $depth): Node {
    if ($depth === 0) {
        return new Node();
    }
    return new Node(makeTree($depth - 1), makeTree($depth - 1));
}

function checkTree(Node $node): int {
    if ($node->left === null || $node->right === null) {
        return 1;
    }
    return 1 + checkTree($node->left) + checkTree($node->right);
}

function solveTrees(int $requested): array {
    $minDepth = 4;
    $effectiveMax = max($minDepth + 2, $requested);
    $stretchDepth = $effectiveMax + 1;

    $stretchCheck = checkTree(makeTree($stretchDepth));
    $longLived = makeTree($effectiveMax);

    $depthRows = [];
    for ($depth = $minDepth; $depth <= $effectiveMax; $depth += 2) {
        $iterations = 1 << ($effectiveMax - $depth + $minDepth);
        $total = 0;
        for ($i = 0; $i < $iterations; $i++) {
            $total += checkTree(makeTree($depth));
        }
        $depthRows[] = [$iterations, $depth, $total];
    }

    $longCheck = checkTree($longLived);
    return [$stretchDepth, $stretchCheck, $depthRows, $effectiveMax, $longCheck];
}
