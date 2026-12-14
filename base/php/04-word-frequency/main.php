<?php
if ($argc < 2) {
    fwrite(STDERR, "Usage: main.php <input_file> [top_n]\n");
    exit(1);
}

$filePath = $argv[1];
$topN = $argc > 2 ? max(0, (int)$argv[2]) : 10;

$raw = file_get_contents($filePath);
if ($raw === false) {
    fwrite(STDERR, "Failed to read {$filePath}\n");
    exit(1);
}

preg_match_all('/[a-z]+/', strtolower($raw), $matches);
$words = $matches[0];
$total = count($words);
$counts = array_count_values($words);

$entries = [];
foreach ($counts as $word => $count) {
    $entries[] = [(string)$word, $count];
}

usort($entries, static function (array $a, array $b): int {
    if ($a[1] !== $b[1]) {
        return $b[1] <=> $a[1];
    }
    return strcmp($a[0], $b[0]);
});

$lines = [];
$limit = min($topN, count($entries));
for ($i = 0; $i < $limit; $i++) {
    $lines[] = $entries[$i][0] . ' ' . $entries[$i][1];
}
$lines[] = 'total ' . $total . ' unique ' . count($counts);
echo implode("\n", $lines) . "\n";
