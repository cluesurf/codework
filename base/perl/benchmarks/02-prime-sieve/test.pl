#!/usr/bin/env perl
use strict;
use warnings;
use FindBin;
require "$FindBin::Bin/code.pl";

my $limit = @ARGV ? int($ARGV[0]) : 1000000;
my ($count, $last_prime, $sum) = solve_sieve($limit);
print "$count $last_prime $sum\n";
