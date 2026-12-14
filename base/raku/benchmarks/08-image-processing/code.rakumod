unit module code;

sub clamp-index(Int:D $value, Int:D $maximum --> Int) {
    $value < 0 ?? 0 !! ($value > $maximum ?? $maximum !! $value)
}

sub new-num64-array(Int:D $count --> array[num64]) {
    my array[num64] $values = array[num64].new;
    $values[$count - 1] = 0e0 if $count > 0;
    $values
}

sub process-ppm(Buf:D $bytes, Int:D $out-width, Int:D $out-height) is export {
    my Int $length = $bytes.elems;
    my Int $offset = 0;
    my @tokens;

    while @tokens.elems < 4 && $offset < $length {
        my Int $current = $bytes[$offset].Int;
        if $current == 35 {
            while $offset < $length && $bytes[$offset].Int != 10 {
                $offset += 1;
            }
            $offset += 1;
        } elsif $current == 32 || $current == 9 || $current == 10 || $current == 13 {
            $offset += 1;
        } else {
            my $token = '';
            while $offset < $length {
                my Int $ch = $bytes[$offset].Int;
                last if $ch == 32 || $ch == 9 || $ch == 10 || $ch == 13 || $ch == 35;
                $token ~= chr($ch);
                $offset += 1;
            }
            @tokens.push($token);
        }
    }
    $offset += 1 if $offset < $length;

    my Int $in-width = @tokens[1].Int;
    my Int $in-height = @tokens[2].Int;
    my array[num64] $gray = new-num64-array($in-width * $in-height);

    for ^($in-width * $in-height) -> $index {
        my Int $base = $offset + $index * 3;
        $gray[$index] = 0.299e0 * $bytes[$base].Num + 0.587e0 * $bytes[$base + 1].Num + 0.114e0 * $bytes[$base + 2].Num;
    }

    my array[num64] $resized = new-num64-array($out-width * $out-height);
    for ^$out-height -> $dy {
        my num64 $sy = $out-height > 1 ?? ($dy * ($in-height - 1) / ($out-height - 1)).Num !! 0e0;
        my Int $y0 = $sy.floor;
        my Int $y1 = clamp-index($y0 + 1, $in-height - 1);
        my num64 $fy = $sy - $y0;
        for ^$out-width -> $dx {
            my num64 $sx = $out-width > 1 ?? ($dx * ($in-width - 1) / ($out-width - 1)).Num !! 0e0;
            my Int $x0 = $sx.floor;
            my Int $x1 = clamp-index($x0 + 1, $in-width - 1);
            my num64 $fx = $sx - $x0;
            my num64 $top = $gray[$y0 * $in-width + $x0] * (1e0 - $fx) + $gray[$y0 * $in-width + $x1] * $fx;
            my num64 $bottom = $gray[$y1 * $in-width + $x0] * (1e0 - $fx) + $gray[$y1 * $in-width + $x1] * $fx;
            $resized[$dy * $out-width + $dx] = $top * (1e0 - $fy) + $bottom * $fy;
        }
    }

    my @weights = 1e0, 4e0, 6e0, 4e0, 1e0;
    my array[num64] $blurred = new-num64-array($out-width * $out-height);
    for ^$out-height -> $row {
        for ^$out-width -> $column {
            my num64 $total = 0e0;
            for -2..2 -> $ky {
                my Int $sy = clamp-index($row + $ky, $out-height - 1);
                my num64 $wy = @weights[$ky + 2];
                for -2..2 -> $kx {
                    my Int $sx = clamp-index($column + $kx, $out-width - 1);
                    $total += $resized[$sy * $out-width + $sx] * $wy * @weights[$kx + 2];
                }
            }
            $blurred[$row * $out-width + $column] = $total / 256e0;
        }
    }

    my array[num64] $magnitude = new-num64-array($out-width * $out-height);
    my num64 $min-mag = 1e30;
    my num64 $max-mag = -1e30;
    for ^$out-height -> $row {
        my Int $y-up = clamp-index($row - 1, $out-height - 1);
        my Int $y-down = clamp-index($row + 1, $out-height - 1);
        for ^$out-width -> $column {
            my Int $x-left = clamp-index($column - 1, $out-width - 1);
            my Int $x-right = clamp-index($column + 1, $out-width - 1);
            my num64 $gx = -$blurred[$y-up * $out-width + $x-left] + $blurred[$y-up * $out-width + $x-right]
                - 2e0 * $blurred[$row * $out-width + $x-left] + 2e0 * $blurred[$row * $out-width + $x-right]
                - $blurred[$y-down * $out-width + $x-left] + $blurred[$y-down * $out-width + $x-right];
            my num64 $gy = -$blurred[$y-up * $out-width + $x-left] - 2e0 * $blurred[$y-up * $out-width + $column] - $blurred[$y-up * $out-width + $x-right]
                + $blurred[$y-down * $out-width + $x-left] + 2e0 * $blurred[$y-down * $out-width + $column] + $blurred[$y-down * $out-width + $x-right];
            my num64 $mag = sqrt($gx * $gx + $gy * $gy);
            $magnitude[$row * $out-width + $column] = $mag;
            $min-mag = $mag if $mag < $min-mag;
            $max-mag = $mag if $mag > $max-mag;
        }
    }

    my buf8 $pixels = buf8.allocate($out-width * $out-height, 0);
    my Int $min-pixel = 255;
    my Int $max-pixel = 0;
    my Int $pixel-sum = 0;
    my num64 $span = $max-mag - $min-mag;
    for ^($out-width * $out-height) -> $index {
        my Int $pixel = $span < 1e-12
            ?? 0
            !! clamp-index((($magnitude[$index] - $min-mag) * 255e0 / $span + 0.5e0).floor, 255);
        $pixels[$index] = $pixel;
        $min-pixel = $pixel if $pixel < $min-pixel;
        $max-pixel = $pixel if $pixel > $max-pixel;
        $pixel-sum += $pixel;
    }

    {
        pixels        => $pixels,
        minimum-pixel => $min-pixel,
        maximum-pixel => $max-pixel,
        mean-pixel    => $pixel-sum / ($out-width * $out-height),
        pixel-sum     => $pixel-sum,
    }
}
