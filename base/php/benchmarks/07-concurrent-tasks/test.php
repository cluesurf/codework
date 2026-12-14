<?php
require_once __DIR__ . '/code.php';

if ($argc < 4) {
    fwrite(STDERR, "Usage: test.php <base_url> <jobs_file> <concurrency>\n");
    exit(1);
}

$baseUrl = rtrim($argv[1], '/');
$jobsPath = $argv[2];
$concurrency = max(1, (int)$argv[3]);

$rawContent = file_get_contents($jobsPath);
if ($rawContent === false) {
    fwrite(STDERR, "Failed to read jobs file\n");
    exit(1);
}

$jobs = [];
foreach (preg_split('/\r?\n/', $rawContent) as $raw) {
    $line = trim($raw);
    if ($line === '' || str_starts_with($line, '#')) {
        continue;
    }
    $parts = preg_split('/\s+/', $line);
    if (count($parts) >= 2) {
        $jobs[] = [$parts[0], (int)$parts[1]];
    }
}

$results = runTasks($baseUrl, $jobs, $concurrency);

$completed = 0;
$failed = 0;
$checksum = 0;
$lines = [];

foreach ($results as [$jobId, $status, $detail]) {
    if ($status === 'ok') {
        $completed++;
        $checksum += $detail;
        $lines[] = "{$jobId} ok {$detail}";
    } elseif ($status === 'http_error') {
        $failed++;
        $lines[] = "{$jobId} http_error {$detail}";
    } else {
        $failed++;
        $lines[] = "{$jobId} timeout";
    }
}

$lines[] = "completed {$completed} failed {$failed} checksum {$checksum}";
echo implode("\n", $lines) . "\n";
