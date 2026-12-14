<?php
require_once __DIR__ . '/code.php';

if ($argc < 5) {
    fwrite(STDERR, "Usage: test.php <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n");
    exit(1);
}

$inputPath = $argv[1];
$outputPath = $argv[2];
$outW = (int)$argv[3];
$outH = (int)$argv[4];

$raw = file_get_contents($inputPath);
if ($raw === false) {
    fwrite(STDERR, "Failed to read input PPM\n");
    exit(1);
}

[$pixels, $minByte, $maxByte, $mean, $total] = processImage($raw, $outW, $outH);

$header = "P5\n{$outW} {$outH}\n255\n";
file_put_contents($outputPath, $header . $pixels);

printf("dimensions %dx%d min %d max %d mean %.4f sum %d\n", $outW, $outH, $minByte, $maxByte, $mean, $total);
