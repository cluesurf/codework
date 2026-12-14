<?php
require_once __DIR__ . '/code.php';

if ($argc < 2) {
    fwrite(STDERR, "Usage: test.php <input_file> [top_n]\n");
    exit(1);
}

$filePath = $argv[1];
$topN = $argc > 2 ? max(0, (int)$argv[2]) : 10;

$raw = file_get_contents($filePath);
if ($raw === false) {
    fwrite(STDERR, "Failed to read {$filePath}\n");
    exit(1);
}

[$topEntries, $total, $unique] = wordFrequency($raw, $topN);

$lines = [];
foreach ($topEntries as [$word, $count]) {
    $lines[] = $word . ' ' . $count;
}
$lines[] = 'total ' . $total . ' unique ' . $unique;
echo implode("\n", $lines) . "\n";
