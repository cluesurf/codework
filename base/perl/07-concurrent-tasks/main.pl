#!/usr/bin/env perl
use strict;
use warnings;
use IO::Socket::INET;
use IO::Select;
use Time::HiRes qw(time);
use POSIX qw(EAGAIN EWOULDBLOCK EINPROGRESS);

if (@ARGV < 2) {
    die "Usage: main.pl <base_url> <jobs_file> [concurrency]\n";
}

$SIG{PIPE} = 'IGNORE';

my $base_url = $ARGV[0];
my $jobs_path = $ARGV[1];
my $concurrency = @ARGV > 2 ? int($ARGV[2]) : 4;
$concurrency = 1 if $concurrency < 1;

my $authority = $base_url;
$authority =~ s{\Ahttp://}{};
$authority =~ s{/.*\z}{};
my ($host, $port) = split /:/, $authority, 2;
$port = 80 unless defined $port && $port ne '';
my $host_header = "$host:$port";

sub percent_encode {
    my ($s) = @_;
    $s =~ s/([^A-Za-z0-9\-_.~])/sprintf('%%%02X', ord($1))/ge;
    return $s;
}

sub decode_chunked {
    my ($raw) = @_;
    my $out = '';
    my $pos = 0;
    my $len = length($raw);
    while ($pos < $len) {
        my $crlf = index($raw, "\r\n", $pos);
        return undef if $crlf < 0;
        my $hex = substr($raw, $pos, $crlf - $pos);
        $hex =~ s/;.*\z//;
        $hex =~ s/\s+//g;
        return undef unless $hex =~ /\A[0-9A-Fa-f]+\z/;
        my $chunk_size = hex($hex);
        $pos = $crlf + 2;
        return $out if $chunk_size == 0;
        return undef if $pos + $chunk_size > $len;
        $out .= substr($raw, $pos, $chunk_size);
        $pos += $chunk_size;
        $pos += 2 if $pos + 2 <= $len && substr($raw, $pos, 2) eq "\r\n";
    }
    return $out;
}

sub parse_http_response {
    my ($resp) = @_;
    my ($hdr, $body);
    my $sep = index($resp, "\r\n\r\n");
    if ($sep >= 0) {
        $hdr = substr($resp, 0, $sep);
        $body = substr($resp, $sep + 4);
    } else {
        $sep = index($resp, "\n\n");
        return ('timeout', 0) if $sep < 0;
        $hdr = substr($resp, 0, $sep);
        $body = substr($resp, $sep + 2);
    }

    my ($status_line) = split /\r?\n/, $hdr, 2;
    return ('timeout', 0) unless defined $status_line && $status_line =~ /\AHTTP\/\S+\s+(\d+)/;
    my $status = int($1);
    return ('http_error', $status) if $status != 200;

    if ($hdr =~ /^transfer-encoding:\s*[^\r\n]*chunked/im) {
        $body = decode_chunked($body);
        return ('timeout', 0) unless defined $body;
    }

    $body =~ s/\A\s+//;
    $body =~ s/\s+\z//;
    return ('timeout', 0) unless $body =~ /\A-?\d+\z/;
    return ('ok', int($body));
}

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

my $read_sel = IO::Select->new();
my $write_sel = IO::Select->new();
my %active;
my @results;
my $next_idx = 0;

my $launch_next = sub {
    while (scalar(keys %active) < $concurrency && $next_idx < scalar(@jobs)) {
        my $job = $jobs[$next_idx++];
        my $now = time();
        my $deadline = $now + ($job->{timeout_ms} / 1000.0);

        my $sock = IO::Socket::INET->new(
            PeerAddr => $host,
            PeerPort => $port,
            Proto    => 'tcp',
            Blocking => 0,
        );

        if (!$sock) {
            push @results, { id => $job->{id}, kind => 'timeout', detail => 0 };
            next;
        }

        my $encoded = percent_encode($job->{id});
        my $req = "GET /job/$encoded HTTP/1.1\r\nHost: $host_header\r\nConnection: close\r\n\r\n";

        my $key = fileno($sock);
        $active{$key} = {
            sock     => $sock,
            job      => $job,
            deadline => $deadline,
            req      => $req,
            sent     => 0,
            resp     => '',
            state    => 'writing',
        };
        $write_sel->add($sock);
    }
};

my $finish_entry = sub {
    my ($key, $kind, $detail) = @_;
    my $entry = delete $active{$key};
    return unless $entry;
    my $sock = $entry->{sock};
    $read_sel->remove($sock);
    $write_sel->remove($sock);
    close $sock;
    push @results, { id => $entry->{job}{id}, kind => $kind, detail => $detail };
};

$launch_next->();

while (scalar(keys %active) > 0) {
    my $now = time();
    my $min_rem = 0.05;
    for my $key (keys %active) {
        my $rem = $active{$key}{deadline} - $now;
        if ($rem <= 0) {
            $finish_entry->($key, 'timeout', 0);
        } elsif ($rem < $min_rem) {
            $min_rem = $rem;
        }
    }

    $launch_next->();
    last if scalar(keys %active) == 0;

    $min_rem = 0.001 if $min_rem < 0.001;
    my ($r_ready, $w_ready) = IO::Select->select($read_sel, $write_sel, undef, $min_rem);

    if ($w_ready) {
        for my $sock (@$w_ready) {
            my $key = fileno($sock);
            my $entry = $active{$key};
            next unless $entry && $entry->{state} eq 'writing';

            my $rem_len = length($entry->{req}) - $entry->{sent};
            my $written = syswrite($sock, $entry->{req}, $rem_len, $entry->{sent});
            if (defined $written) {
                $entry->{sent} += $written;
                if ($entry->{sent} >= length($entry->{req})) {
                    $write_sel->remove($sock);
                    $read_sel->add($sock);
                    $entry->{state} = 'reading';
                }
            } elsif ($! != EAGAIN && $! != EWOULDBLOCK && $! != EINPROGRESS) {
                $finish_entry->($key, 'timeout', 0);
            }
        }
    }

    if ($r_ready) {
        for my $sock (@$r_ready) {
            my $key = fileno($sock);
            my $entry = $active{$key};
            next unless $entry && $entry->{state} eq 'reading';

            my $buf = '';
            my $n = sysread($sock, $buf, 4096);
            if (defined $n) {
                if ($n > 0) {
                    $entry->{resp} .= $buf;
                } else {
                    my ($kind, $detail) = parse_http_response($entry->{resp});
                    $finish_entry->($key, $kind, $detail);
                }
            } elsif ($! != EAGAIN && $! != EWOULDBLOCK) {
                $finish_entry->($key, 'timeout', 0);
            }
        }
    }

    $launch_next->();
}

@results = sort { $a->{id} cmp $b->{id} } @results;

my $completed = 0;
my $failed = 0;
my $checksum = 0;

for my $res (@results) {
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
