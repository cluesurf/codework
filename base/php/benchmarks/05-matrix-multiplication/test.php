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

[$size, $trace, $total, $c00, $cmid, $clast] = solveMatrix($content);

printf("size %d\n", $size);
printf("trace %.6f\n", $trace);
printf("sum %.6f\n", $total);
printf("corners %.6f %.6f %.6f\n", $c00, $cmid, $clast);
