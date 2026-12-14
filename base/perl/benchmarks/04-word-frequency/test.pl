#!/usr/bin/env perl
use strict;
use warnings;
use FindBin;
require "$FindBin::Bin/code.pl";

if (@ARGV < 1) {
    die "Usage: test.pl <file_path> [top_n]\n";
}

my $file_path = $ARGV[0];
my $top_n = @ARGV > 1 ? int($ARGV[1]) : 10;

open my $fh, '<:raw', $file_path or die "Failed to open $file_path: $!\n";
local $/;
my $content = <$fh>;
close $fh;

my ($top_entries, $total, $unique) = word_frequency($content, $top_n);
for my $entry (@$top_entries) {
    print "$entry->[0] $entry->[1]\n";
}
print "total $total unique $unique\n";
