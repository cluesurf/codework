#!/usr/bin/env perl
use strict;
use warnings;

if (@ARGV < 1) {
    die "Usage: main.pl <matrix_file>\n";
}

my $file_path = $ARGV[0];
open my $fh, '<', $file_path or die "Failed to open $file_path: $!\n";
local $/;
my $raw = <$fh>;
close $fh;

my @tokens = split /\s+/, $raw;
shift @tokens while @tokens && $tokens[0] eq '';

my $n = int($tokens[0]);
my $count = $n * $n;

my @a = map { 0.0 + $_ } @tokens[1 .. $count];
my @b = map { 0.0 + $_ } @tokens[$count + 1 .. 2 * $count];
my @c = (0.0) x $count;

for (my $i = 0; $i < $n; $i++) {
    my $i_row = $i * $n;
    for (my $k = 0; $k < $n; $k++) {
        my $aik = $a[$i_row + $k];
        my $k_row = $k * $n;
        for (my $j = 0; $j < $n; $j++) {
            $c[$i_row + $j] += $aik * $b[$k_row + $j];
        }
    }
}

my $trace = 0.0;
for (my $i = 0; $i < $n; $i++) {
    $trace += $c[$i * $n + $i];
}

my $sum = 0.0;
$sum += $_ for @c;

my $mid = int($n / 2);
my $c00 = $c[0];
my $cmid = $c[$mid * $n + $mid];
my $clast = $c[$count - 1];

printf "size %d\n", $n;
printf "trace %.6f\n", $trace;
printf "sum %.6f\n", $sum;
printf "corners %.6f %.6f %.6f\n", $c00, $cmid, $clast;
