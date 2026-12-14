#!/usr/bin/env perl
use strict;
use warnings;
use FindBin;
require "$FindBin::Bin/code.pl";

if (@ARGV < 1) {
    die "Usage: test.pl <matrix_file>\n";
}

my $file_path = $ARGV[0];
open my $fh, '<', $file_path or die "Failed to open $file_path: $!\n";
local $/;
my $raw = <$fh>;
close $fh;

my ($n, $trace, $sum, $c00, $cmid, $clast) = solve_matrix($raw);

printf "size %d\n", $n;
printf "trace %.6f\n", $trace;
printf "sum %.6f\n", $sum;
printf "corners %.6f %.6f %.6f\n", $c00, $cmid, $clast;
