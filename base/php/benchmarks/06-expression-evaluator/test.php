<?php
require_once __DIR__ . '/code.php';

if ($argc < 2) {
    fwrite(STDERR, "Usage: test.php <input_file>\n");
    exit(1);
}

$content = file_get_contents($argv[1]);
if ($content === false) {
    fwrite(STDERR, "Failed to read input file\n");
    exit(1);
}

$rawLines = preg_split('/\r?\n/', $content);
$output = [];
foreach ($rawLines as $raw) {
    $line = trim($raw);
    if ($line === '' || str_starts_with($line, '#')) {
        continue;
    }
    try {
        $val = evaluateLine($line);
        $normalized = abs($val) < 1e-12 ? 0.0 : $val;
        $output[] = sprintf('ok %.6f', $normalized);
    } catch (EvalFailure $err) {
        $output[] = 'error ' . $err->errorCode;
    } catch (Throwable $err) {
        $output[] = 'error syntax_error';
    }
}

echo empty($output) ? '' : implode("\n", $output) . "\n";
