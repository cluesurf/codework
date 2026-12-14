<?php
function wordFrequency(string $raw, int $topN): array {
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

    $limit = min($topN, count($entries));
    $topEntries = array_slice($entries, 0, $limit);
    return [$topEntries, $total, count($counts)];
}
