<?php
function clampInt(int $value, int $lo, int $hi): int {
    if ($value < $lo) {
        return $lo;
    }
    if ($value > $hi) {
        return $hi;
    }
    return $value;
}

function parseP6Header(string $buf): array {
    $length = strlen($buf);
    $i = 0;
    $tokens = [];
    while (count($tokens) < 4 && $i < $length) {
        while ($i < $length) {
            $b = ord($buf[$i]);
            if ($b !== 32 && $b !== 9 && $b !== 10 && $b !== 13) {
                break;
            }
            $i++;
        }
        if ($i < $length && ord($buf[$i]) === 35) {
            while ($i < $length && ord($buf[$i]) !== 10) {
                $i++;
            }
            continue;
        }
        $start = $i;
        while ($i < $length) {
            $b = ord($buf[$i]);
            if ($b === 32 || $b === 9 || $b === 10 || $b === 13 || $b === 35) {
                break;
            }
            $i++;
        }
        if ($i > $start) {
            $tokens[] = substr($buf, $start, $i - $start);
        }
    }

    if (count($tokens) < 4 || $tokens[0] !== 'P6' || (int)$tokens[3] !== 255) {
        throw new RuntimeException('Expected binary P6 PPM with maxval 255');
    }

    return [(int)$tokens[1], (int)$tokens[2], $i + 1];
}

function processImage(string $raw, int $outW, int $outH): array {
    [$inW, $inH, $offset] = parseP6Header($raw);
    $inPixels = $inW * $inH;

    $gray = array_fill(0, $inPixels, 0.0);
    $p = $offset;
    for ($i = 0; $i < $inPixels; $i++) {
        $gray[$i] = 0.299 * ord($raw[$p]) + 0.587 * ord($raw[$p + 1]) + 0.114 * ord($raw[$p + 2]);
        $p += 3;
    }

    $outPixels = $outW * $outH;
    $resized = array_fill(0, $outPixels, 0.0);
    $sxX0 = [];
    $sxX1 = [];
    $sxOm = [];
    $sxFx = [];

    for ($dx = 0; $dx < $outW; $dx++) {
        $sx = $outW > 1 ? ($dx * ($inW - 1)) / ($outW - 1) : 0.0;
        $x0 = (int)floor($sx);
        $x1 = $x0 + 1 < $inW ? $x0 + 1 : $inW - 1;
        $fx = $sx - $x0;
        $sxX0[$dx] = $x0;
        $sxX1[$dx] = $x1;
        $sxOm[$dx] = 1.0 - $fx;
        $sxFx[$dx] = $fx;
    }

    for ($dy = 0; $dy < $outH; $dy++) {
        $sy = $outH > 1 ? ($dy * ($inH - 1)) / ($outH - 1) : 0.0;
        $y0 = (int)floor($sy);
        $y1 = $y0 + 1 < $inH ? $y0 + 1 : $inH - 1;
        $fy = $sy - $y0;
        $oneMFy = 1.0 - $fy;
        $row0 = $y0 * $inW;
        $row1 = $y1 * $inW;
        $dstRow = $dy * $outW;
        for ($dx = 0; $dx < $outW; $dx++) {
            $x0 = $sxX0[$dx];
            $x1 = $sxX1[$dx];
            $omx = $sxOm[$dx];
            $fx = $sxFx[$dx];
            $resized[$dstRow + $dx] =
                $omx * $oneMFy * $gray[$row0 + $x0] +
                $fx * $oneMFy * $gray[$row0 + $x1] +
                $omx * $fy * $gray[$row1 + $x0] +
                $fx * $fy * $gray[$row1 + $x1];
        }
    }

    $xm2 = [];
    $xm1 = [];
    $xp1 = [];
    $xp2 = [];
    for ($x = 0; $x < $outW; $x++) {
        $xm2[$x] = clampInt($x - 2, 0, $outW - 1);
        $xm1[$x] = clampInt($x - 1, 0, $outW - 1);
        $xp1[$x] = clampInt($x + 1, 0, $outW - 1);
        $xp2[$x] = clampInt($x + 2, 0, $outW - 1);
    }

    $horiz = array_fill(0, $outPixels, 0.0);
    for ($y = 0; $y < $outH; $y++) {
        $row = $y * $outW;
        for ($x = 0; $x < $outW; $x++) {
            $horiz[$row + $x] =
                $resized[$row + $xm2[$x]] +
                4.0 * $resized[$row + $xm1[$x]] +
                6.0 * $resized[$row + $x] +
                4.0 * $resized[$row + $xp1[$x]] +
                $resized[$row + $xp2[$x]];
        }
    }

    $blurred = array_fill(0, $outPixels, 0.0);
    $inv256 = 1.0 / 256.0;
    for ($y = 0; $y < $outH; $y++) {
        $ym2 = clampInt($y - 2, 0, $outH - 1) * $outW;
        $ym1 = clampInt($y - 1, 0, $outH - 1) * $outW;
        $y0 = $y * $outW;
        $yp1 = clampInt($y + 1, 0, $outH - 1) * $outW;
        $yp2 = clampInt($y + 2, 0, $outH - 1) * $outW;
        for ($x = 0; $x < $outW; $x++) {
            $blurred[$y0 + $x] = (
                $horiz[$ym2 + $x] +
                4.0 * $horiz[$ym1 + $x] +
                6.0 * $horiz[$y0 + $x] +
                4.0 * $horiz[$yp1 + $x] +
                $horiz[$yp2 + $x]
            ) * $inv256;
        }
    }

    $edges = array_fill(0, $outPixels, 0.0);
    $minVal = INF;
    $maxVal = -INF;
    for ($y = 0; $y < $outH; $y++) {
        $ym1 = clampInt($y - 1, 0, $outH - 1) * $outW;
        $y0 = $y * $outW;
        $yp1 = clampInt($y + 1, 0, $outH - 1) * $outW;
        for ($x = 0; $x < $outW; $x++) {
            $l = $xm1[$x];
            $r = $xp1[$x];
            $tl = $blurred[$ym1 + $l];
            $tc = $blurred[$ym1 + $x];
            $tr = $blurred[$ym1 + $r];
            $ml = $blurred[$y0 + $l];
            $mr = $blurred[$y0 + $r];
            $bl = $blurred[$yp1 + $l];
            $bc = $blurred[$yp1 + $x];
            $br = $blurred[$yp1 + $r];
            $gx = -$tl + $tr - 2.0 * $ml + 2.0 * $mr - $bl + $br;
            $gy = -$tl - 2.0 * $tc - $tr + $bl + 2.0 * $bc + $br;
            $mag = hypot($gx, $gy);
            $edges[$y0 + $x] = $mag;
            if ($mag < $minVal) {
                $minVal = $mag;
            }
            if ($mag > $maxVal) {
                $maxVal = $mag;
            }
        }
    }

    $pixels = str_repeat("\x00", $outPixels);
    $span = $maxVal - $minVal;
    $minByte = 255;
    $maxByte = 0;
    $total = 0;

    if ($span < 1e-12) {
        $minByte = 0;
        $maxByte = 0;
    } else {
        $scale = 255.0 / $span;
        for ($i = 0; $i < $outPixels; $i++) {
            $val = (int)floor(($edges[$i] - $minVal) * $scale + 0.5);
            if ($val < 0) {
                $val = 0;
            } elseif ($val > 255) {
                $val = 255;
            }
            $pixels[$i] = chr($val);
            if ($val < $minByte) {
                $minByte = $val;
            }
            if ($val > $maxByte) {
                $maxByte = $val;
            }
            $total += $val;
        }
    }

    $mean = $total / $outPixels;
    return [$pixels, $minByte, $maxByte, $mean, $total];
}
