#!/usr/bin/env perl
use strict;
use warnings;
use FindBin;
require "$FindBin::Bin/code.pl";

if (@ARGV < 4) {
    die "Usage: test.pl <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n";
}

my $input_path  = $ARGV[0];
my $output_path = $ARGV[1];
my $out_w       = int($ARGV[2]);
my $out_h       = int($ARGV[3]);

open my $in_fh, '<:raw', $input_path or die "Failed to open $input_path: $!\n";
local $/;
my $raw = <$in_fh>;
close $in_fh;

my ($out_bytes, $min_byte, $max_byte, $mean, $total) = process_image($raw, $out_w, $out_h);

open my $out_fh, '>:raw', $output_path or die "Failed to write $output_path: $!\n";
print $out_fh "P5\n$out_w $out_h\n255\n";
print $out_fh pack('C*', @$out_bytes);
close $out_fh;

printf "dimensions %dx%d min %d max %d mean %.4f sum %d\n", $out_w, $out_h, $min_byte, $max_byte, $mean, $total;
