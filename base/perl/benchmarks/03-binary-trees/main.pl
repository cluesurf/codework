#!/usr/bin/env perl
use strict;
use warnings;

sub make_tree {
    my ($depth) = @_;
    return [] if $depth == 0;
    return [make_tree($depth - 1), make_tree($depth - 1)];
}

sub check_tree {
    my ($node) = @_;
    return 1 unless @$node;
    return 1 + check_tree($node->[0]) + check_tree($node->[1]);
}

my $requested = @ARGV ? int($ARGV[0]) : 14;
my $min_depth = 4;
my $effective_max = $requested < $min_depth + 2 ? $min_depth + 2 : $requested;
my $stretch_depth = $effective_max + 1;

my $stretch_check = check_tree(make_tree($stretch_depth));
print "stretch tree of depth $stretch_depth\t check: $stretch_check\n";

my $long_lived = make_tree($effective_max);

for (my $depth = $min_depth; $depth <= $effective_max; $depth += 2) {
    my $iterations = 1 << ($effective_max - $depth + $min_depth);
    my $total = 0;
    for (my $i = 0; $i < $iterations; $i++) {
        $total += check_tree(make_tree($depth));
    }
    print "$iterations\t trees of depth $depth\t check: $total\n";
}

my $long_check = check_tree($long_lived);
print "long lived tree of depth $effective_max\t check: $long_check\n";
