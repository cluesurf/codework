<?php
if ($argc < 2) {
    fwrite(STDERR, "Usage: main.php <input_file>\n");
    exit(1);
}

$content = file_get_contents($argv[1]);
if ($content === false) {
    fwrite(STDERR, "Failed to read input file\n");
    exit(1);
}

$tokens = preg_split('/\s+/', trim($content));
$size = (int)$tokens[0];
$count = $size * $size;

$left = [];
for ($i = 0; $i < $count; $i++) {
    $left[] = (float)$tokens[1 + $i];
}

$rightRows = [];
for ($k = 0; $k < $size; $k++) {
    $row = [];
    $base = 1 + $count + $k * $size;
    for ($col = 0; $col < $size; $col++) {
        $row[] = (float)$tokens[$base + $col];
    }
    $rightRows[] = $row;
}

$productRows = [];
for ($row = 0; $row < $size; $row++) {
    $leftOffset = $row * $size;
    $productRow = array_fill(0, $size, 0.0);
    for ($inner = 0; $inner < $size; $inner++) {
        $scale = $left[$leftOffset + $inner];
        if ($scale == 0.0) {
            continue;
        }
        $bRow = $rightRows[$inner];
        for ($col = 0; $col < $size; $col++) {
            $productRow[$col] += $scale * $bRow[$col];
        }
    }
    $productRows[] = $productRow;
}

$trace = 0.0;
$total = 0.0;
for ($i = 0; $i < $size; $i++) {
    $r = $productRows[$i];
    $trace += $r[$i];
    for ($j = 0; $j < $size; $j++) {
        $total += $r[$j];
    }
}

$mid = intdiv($size, 2);
printf("size %d\n", $size);
printf("trace %.6f\n", $trace);
printf("sum %.6f\n", $total);
printf("corners %.6f %.6f %.6f\n", $productRows[0][0], $productRows[$mid][$mid], $productRows[$size - 1][$size - 1]);
