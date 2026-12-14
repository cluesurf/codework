<?php
if ($argc < 4) {
    fwrite(STDERR, "Usage: main.php <base_url> <jobs_file> <concurrency>\n");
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

$results = [];
$totalJobs = count($jobs);

if ($totalJobs > 0) {
    $mh = curl_multi_init();
    $handleMap = [];
    $nextIdx = 0;
    $inFlight = 0;

    $addJob = static function (string $jobId, int $timeoutMs) use ($mh, $baseUrl, &$handleMap, &$inFlight): void {
        $ch = curl_init();
        $endpoint = $baseUrl . '/job/' . rawurlencode($jobId);
        curl_setopt_array($ch, [
            CURLOPT_URL => $endpoint,
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_TIMEOUT_MS => $timeoutMs,
            CURLOPT_CONNECTTIMEOUT_MS => $timeoutMs,
            CURLOPT_NOSIGNAL => 1,
            CURLOPT_PROXY => '',
            CURLOPT_FOLLOWLOCATION => false,
        ]);
        curl_multi_add_handle($mh, $ch);
        $handleMap[spl_object_id($ch)] = $jobId;
        $inFlight++;
    };

    $initial = min($concurrency, $totalJobs);
    for ($i = 0; $i < $initial; $i++) {
        $addJob($jobs[$nextIdx][0], $jobs[$nextIdx][1]);
        $nextIdx++;
    }

    do {
        do {
            $mrc = curl_multi_exec($mh, $running);
        } while ($mrc === CURLM_CALL_MULTI_PERFORM);

        while (($info = curl_multi_info_read($mh)) !== false) {
            $ch = $info['handle'];
            $errno = $info['result'];
            $objId = spl_object_id($ch);
            $jobId = $handleMap[$objId];
            unset($handleMap[$objId]);

            if ($errno !== CURLE_OK) {
                $results[] = [$jobId, 'timeout', 0];
            } else {
                $status = (int)curl_getinfo($ch, CURLINFO_HTTP_CODE);
                if ($status !== 200) {
                    $results[] = [$jobId, 'http_error', $status];
                } else {
                    $body = trim((string)curl_multi_getcontent($ch));
                    $results[] = [$jobId, 'ok', (int)$body];
                }
            }

            curl_multi_remove_handle($mh, $ch);
            curl_close($ch);
            $inFlight--;

            if ($nextIdx < $totalJobs) {
                $addJob($jobs[$nextIdx][0], $jobs[$nextIdx][1]);
                $nextIdx++;
                do {
                    $mrc = curl_multi_exec($mh, $running);
                } while ($mrc === CURLM_CALL_MULTI_PERFORM);
            }
        }

        if ($inFlight > 0 && $running > 0) {
            $rc = curl_multi_select($mh, 0.05);
            if ($rc === -1) {
                usleep(1000);
            }
        }
    } while ($inFlight > 0 || $nextIdx < $totalJobs);

    curl_multi_close($mh);
}

usort($results, static function (array $a, array $b): int {
    return strcmp($a[0], $b[0]);
});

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
