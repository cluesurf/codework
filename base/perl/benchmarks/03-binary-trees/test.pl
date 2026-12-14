#!/usr/bin/env perl
use strict;
use warnings;
use FindBin;
require "$FindBin::Bin/code.pl";

my $requested = @ARGV ? int($ARGV[0]) : 14;
my ($stretch_depth, $stretch_check, $depth_rows, $effective_max, $long_check) = solve_trees($requested);

print "stretch tree of depth $stretch_depth\t check: $stretch_check\n";
for my $row (@$depth_rows) {
    my ($iterations, $depth, $total) = @$row;
    print "$iterations\t trees of depth $depth\t check: $total\n";
}
print "long lived tree of depth $effective_max\t check: $long_check\n";
