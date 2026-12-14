<?php
$limit = $argc > 1 ? (int)$argv[1] : 1000000;
if ($limit < 2) {
    echo "0 0 0\n";
    exit(0);
}

$isPrime = str_repeat("\x01", $limit + 1);
$isPrime[0] = "\x00";
$isPrime[1] = "\x00";

$root = (int)floor(sqrt($limit));
for ($p = 2; $p <= $root; $p++) {
    if ($isPrime[$p] === "\x01") {
        for ($m = $p * $p; $m <= $limit; $m += $p) {
            $isPrime[$m] = "\x00";
        }
    }
}

$count = 0;
$lastPrime = 0;
$total = 0;
for ($i = 2; $i <= $limit; $i++) {
    if ($isPrime[$i] === "\x01") {
        $count++;
        $lastPrime = $i;
        $total += $i;
    }
}

echo "{$count} {$lastPrime} {$total}\n";
