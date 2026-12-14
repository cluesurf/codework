#!/usr/bin/env perl
use strict;
use warnings;
use FindBin;
require "$FindBin::Bin/code.pl";

if (@ARGV < 2) {
    die "Usage: test.pl <base_url> <jobs_file> [concurrency]\n";
}

$SIG{PIPE} = 'IGNORE';

my $base_url = $ARGV[0];
my $jobs_path = $ARGV[1];
my $concurrency = @ARGV > 2 ? int($ARGV[2]) : 4;
$concurrency = 1 if $concurrency < 1;

open my $fh, '<', $jobs_path or die "Failed to open $jobs_path: $!\n";
my @jobs;
while (my $line = <$fh>) {
    $line =~ s/\A\s+//;
    $line =~ s/\s+\z//;
    next if $line eq '' || substr($line, 0, 1) eq '#';
    my ($id, $timeout_ms) = split /\s+/, $line;
    next unless defined $id && defined $timeout_ms;
    push @jobs, { id => $id, timeout_ms => int($timeout_ms) };
}
close $fh;

my $results = run_tasks($base_url, \@jobs, $concurrency);

my $completed = 0;
my $failed = 0;
my $checksum = 0;

for my $res (@$results) {
    if ($res->{kind} eq 'ok') {
        $completed++;
        $checksum += $res->{detail};
        print "$res->{id} ok $res->{detail}\n";
    } elsif ($res->{kind} eq 'http_error') {
        $failed++;
        print "$res->{id} http_error $res->{detail}\n";
    } else {
        $failed++;
        print "$res->{id} timeout\n";
    }
}

print "completed $completed failed $failed checksum $checksum\n";
