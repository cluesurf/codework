<?php
ini_set('memory_limit', '512M');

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

$requested = $argc > 1 ? (int)$argv[1] : 14;
$minDepth = 4;
$effectiveMax = max($minDepth + 2, $requested);
$stretchDepth = $effectiveMax + 1;

echo "stretch tree of depth {$stretchDepth}\t check: " . checkTree(makeTree($stretchDepth)) . "\n";

$longLived = makeTree($effectiveMax);

for ($depth = $minDepth; $depth <= $effectiveMax; $depth += 2) {
    $iterations = 1 << ($effectiveMax - $depth + $minDepth);
    $total = 0;
    for ($i = 0; $i < $iterations; $i++) {
        $total += checkTree(makeTree($depth));
    }
    echo "{$iterations}\t trees of depth {$depth}\t check: {$total}\n";
}

echo "long lived tree of depth {$effectiveMax}\t check: " . checkTree($longLived) . "\n";
