#!/usr/bin/env perl
use strict;
use warnings;
use FindBin;
require "$FindBin::Bin/code.pl";

if (@ARGV < 1) {
    die "Usage: test.pl <expressions_file>\n";
}

open my $fh, '<', $ARGV[0] or die "Failed to open $ARGV[0]: $!\n";
while (my $raw = <$fh>) {
    $raw =~ s/\A\s+//;
    $raw =~ s/\s+\z//;
    next if $raw eq '' || substr($raw, 0, 1) eq '#';

    my $result;
    my $ok = eval {
        $result = evaluate_line($raw);
        1;
    };
    if ($ok) {
        $result = 0.0 if abs($result) < 1e-12;
        printf "ok %.6f\n", $result;
    } else {
        my $err = $@ || '';
        if ($err =~ /\AERR:([a-z_]+)/) {
            print "error $1\n";
        } else {
            print "error syntax_error\n";
        }
    }
}
close $fh;
