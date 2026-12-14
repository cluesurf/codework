use strict;
use warnings;
use POSIX qw(floor);

sub clamp_int {
    my ($v, $lo, $hi) = @_;
    return $lo if $v < $lo;
    return $hi if $v > $hi;
    return $v;
}

sub process_image {
    my ($raw, $out_w, $out_h) = @_;

    my $raw_len = length($raw);
    my $i = 0;
    my @tokens;
    while (@tokens < 4 && $i < $raw_len) {
        while ($i < $raw_len) {
            my $b = ord(substr($raw, $i, 1));
            last unless $b == 32 || $b == 9 || $b == 10 || $b == 13;
            $i++;
        }
        if ($i < $raw_len && ord(substr($raw, $i, 1)) == 35) {
            while ($i < $raw_len && ord(substr($raw, $i, 1)) != 10) {
                $i++;
            }
            next;
        }
        my $start = $i;
        while ($i < $raw_len) {
            my $b = ord(substr($raw, $i, 1));
            last if $b == 32 || $b == 9 || $b == 10 || $b == 13 || $b == 35;
            $i++;
        }
        if ($i > $start) {
            push @tokens, substr($raw, $start, $i - $start);
        }
    }

    if (@tokens < 4 || $tokens[0] ne 'P6' || int($tokens[3]) != 255) {
        die "Expected binary P6 PPM with maxval 255\n";
    }

    my $in_w = int($tokens[1]);
    my $in_h = int($tokens[2]);
    my $offset = $i + 1;
    my $in_pixels = $in_w * $in_h;

    my @rgb = unpack('C*', substr($raw, $offset, $in_pixels * 3));
    my @gray;
    $#gray = $in_pixels - 1;
    for (my $idx = 0; $idx < $in_pixels; $idx++) {
        my $p = $idx * 3;
        $gray[$idx] = 0.299 * $rgb[$p] + 0.587 * $rgb[$p + 1] + 0.114 * $rgb[$p + 2];
    }

    my $out_pixels = $out_w * $out_h;
    my (@sx_x0, @sx_x1, @sx_omfx, @sx_fx);
    for (my $dx = 0; $dx < $out_w; $dx++) {
        my $sx = $out_w > 1 ? ($dx * ($in_w - 1)) / ($out_w - 1) : 0.0;
        my $x0 = int(floor($sx));
        my $x1 = $x0 + 1 < $in_w ? $x0 + 1 : $in_w - 1;
        my $fx = $sx - $x0;
        $sx_x0[$dx] = $x0;
        $sx_x1[$dx] = $x1;
        $sx_omfx[$dx] = 1.0 - $fx;
        $sx_fx[$dx] = $fx;
    }

    my @resized;
    $#resized = $out_pixels - 1;
    for (my $dy = 0; $dy < $out_h; $dy++) {
        my $sy = $out_h > 1 ? ($dy * ($in_h - 1)) / ($out_h - 1) : 0.0;
        my $y0 = int(floor($sy));
        my $y1 = $y0 + 1 < $in_h ? $y0 + 1 : $in_h - 1;
        my $fy = $sy - $y0;
        my $omfy = 1.0 - $fy;
        my $row0 = $y0 * $in_w;
        my $row1 = $y1 * $in_w;
        my $dst_row = $dy * $out_w;
        for (my $dx = 0; $dx < $out_w; $dx++) {
            my $x0 = $sx_x0[$dx];
            my $x1 = $sx_x1[$dx];
            my $omfx = $sx_omfx[$dx];
            my $fx = $sx_fx[$dx];
            $resized[$dst_row + $dx] =
                $omfx * $omfy * $gray[$row0 + $x0] +
                $fx   * $omfy * $gray[$row0 + $x1] +
                $omfx * $fy   * $gray[$row1 + $x0] +
                $fx   * $fy   * $gray[$row1 + $x1];
        }
    }

    my (@xm2, @xm1, @xp1, @xp2);
    for (my $x = 0; $x < $out_w; $x++) {
        $xm2[$x] = clamp_int($x - 2, 0, $out_w - 1);
        $xm1[$x] = clamp_int($x - 1, 0, $out_w - 1);
        $xp1[$x] = clamp_int($x + 1, 0, $out_w - 1);
        $xp2[$x] = clamp_int($x + 2, 0, $out_w - 1);
    }

    my @horiz;
    $#horiz = $out_pixels - 1;
    for (my $y = 0; $y < $out_h; $y++) {
        my $row = $y * $out_w;
        for (my $x = 0; $x < $out_w; $x++) {
            $horiz[$row + $x] =
                $resized[$row + $xm2[$x]] +
                4.0 * $resized[$row + $xm1[$x]] +
                6.0 * $resized[$row + $x] +
                4.0 * $resized[$row + $xp1[$x]] +
                $resized[$row + $xp2[$x]];
        }
    }

    my @blurred;
    $#blurred = $out_pixels - 1;
    my $inv_256 = 1.0 / 256.0;
    for (my $y = 0; $y < $out_h; $y++) {
        my $ym2 = clamp_int($y - 2, 0, $out_h - 1) * $out_w;
        my $ym1 = clamp_int($y - 1, 0, $out_h - 1) * $out_w;
        my $y0  = $y * $out_w;
        my $yp1 = clamp_int($y + 1, 0, $out_h - 1) * $out_w;
        my $yp2 = clamp_int($y + 2, 0, $out_h - 1) * $out_w;
        for (my $x = 0; $x < $out_w; $x++) {
            $blurred[$y0 + $x] = (
                $horiz[$ym2 + $x] +
                4.0 * $horiz[$ym1 + $x] +
                6.0 * $horiz[$y0 + $x] +
                4.0 * $horiz[$yp1 + $x] +
                $horiz[$yp2 + $x]
            ) * $inv_256;
        }
    }

    my @edges;
    $#edges = $out_pixels - 1;
    my $min_v = 9**9**9;
    my $max_v = -9**9**9;
    for (my $y = 0; $y < $out_h; $y++) {
        my $ym1 = clamp_int($y - 1, 0, $out_h - 1) * $out_w;
        my $y0  = $y * $out_w;
        my $yp1 = clamp_int($y + 1, 0, $out_h - 1) * $out_w;
        for (my $x = 0; $x < $out_w; $x++) {
            my $l = $xm1[$x];
            my $r = $xp1[$x];
            my $tl = $blurred[$ym1 + $l];
            my $tc = $blurred[$ym1 + $x];
            my $tr = $blurred[$ym1 + $r];
            my $ml = $blurred[$y0 + $l];
            my $mr = $blurred[$y0 + $r];
            my $bl = $blurred[$yp1 + $l];
            my $bc = $blurred[$yp1 + $x];
            my $br = $blurred[$yp1 + $r];
            my $gx = -$tl + $tr - 2.0 * $ml + 2.0 * $mr - $bl + $br;
            my $gy = -$tl - 2.0 * $tc - $tr + $bl + 2.0 * $bc + $br;
            my $mag = sqrt($gx * $gx + $gy * $gy);
            $edges[$y0 + $x] = $mag;
            $min_v = $mag if $mag < $min_v;
            $max_v = $mag if $mag > $max_v;
        }
    }

    my @out_bytes = (0) x $out_pixels;
    my $span = $max_v - $min_v;
    my $min_byte = 255;
    my $max_byte = 0;
    my $total = 0;

    if ($span < 1e-12) {
        $min_byte = 0;
        $max_byte = 0;
    } else {
        my $scale = 255.0 / $span;
        for (my $idx = 0; $idx < $out_pixels; $idx++) {
            my $val = int(floor(($edges[$idx] - $min_v) * $scale + 0.5));
            $val = 0 if $val < 0;
            $val = 255 if $val > 255;
            $out_bytes[$idx] = $val;
            $min_byte = $val if $val < $min_byte;
            $max_byte = $val if $val > $max_byte;
            $total += $val;
        }
    }

    my $mean = $total / $out_pixels;
    return (\@out_bytes, $min_byte, $max_byte, $mean, $total);
}

1;
