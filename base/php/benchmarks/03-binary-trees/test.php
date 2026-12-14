<?php
ini_set('memory_limit', '512M');

require_once __DIR__ . '/code.php';

$requested = $argc > 1 ? (int)$argv[1] : 14;
[$stretchDepth, $stretchCheck, $depthRows, $effectiveMax, $longCheck] = solveTrees($requested);

echo "stretch tree of depth {$stretchDepth}\t check: {$stretchCheck}\n";
foreach ($depthRows as [$iterations, $depth, $total]) {
    echo "{$iterations}\t trees of depth {$depth}\t check: {$total}\n";
}
echo "long lived tree of depth {$effectiveMax}\t check: {$longCheck}\n";
