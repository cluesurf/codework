#!/usr/bin/env perl
use strict;
use warnings;

if (@ARGV < 1) {
    die "Usage: main.pl <file_path> [top_n]\n";
}

my $file_path = $ARGV[0];
my $top_n = @ARGV > 1 ? int($ARGV[1]) : 10;

open my $fh, '<:raw', $file_path or die "Failed to open $file_path: $!\n";
local $/;
my $content = <$fh>;
close $fh;
$content = '' unless defined $content;

my %counts;
my $total = 0;
while ($content =~ /([A-Za-z]+)/g) {
    $counts{lc($1)}++;
    $total++;
}

my @sorted = sort { $counts{$b} <=> $counts{$a} || $a cmp $b } keys %counts;
my $limit = $top_n < @sorted ? $top_n : scalar(@sorted);
for (my $i = 0; $i < $limit; $i++) {
    my $w = $sorted[$i];
    print "$w $counts{$w}\n";
}

my $unique = scalar(@sorted);
print "total $total unique $unique\n";
