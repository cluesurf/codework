<?php
function runTasks(string $baseUrl, array $jobs, int $concurrency): array {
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

    return $results;
}
