unit module code;

sub parse-origin(Str:D $base-url) {
    if $base-url ~~ /^ 'http://' (<-[:/]>+) [':' (\d+)]? / {
        return (~$0, $1 ?? (+$1) !! 80);
    }
    ('127.0.0.1', 80)
}

sub run-single-job(Str:D $host, Int:D $port, Str:D $job-id, Int:D $timeout-milliseconds) {
    my $request-promise = start {
        my $socket = await IO::Socket::Async.connect($host, $port);
        await $socket.print("GET /job/$job-id HTTP/1.1\r\nHost: $host:$port\r\nConnection: close\r\n\r\n");
        my $raw = '';
        react {
            whenever $socket.Supply -> $chunk {
                $raw ~= $chunk;
            }
        }
        $socket.close;
        my ($header, $body) = $raw.split("\r\n\r\n", 2);
        my $status-line = $header.lines[0] // '';
        my $status-code = $status-line ~~ /'HTTP/' \S+ \s+ (\d+)/ ?? +$0 !! 500;
        if $status-code != 200 {
            { job-id => $job-id, outcome => "http_error $status-code", ok => False, value => 0 }
        } else {
            my $value = ($body // '').trim.Int;
            { job-id => $job-id, outcome => "ok $value", ok => True, value => $value }
        }
    };

    my $timer = Promise.in($timeout-milliseconds / 1000.0);
    await Promise.anyof($request-promise, $timer);
    if $request-promise.status == Kept {
        return $request-promise.result;
    }
    { job-id => $job-id, outcome => 'timeout', ok => False, value => 0 }
}

sub run-concurrent-jobs(Str:D $base-url, @jobs, Int:D $concurrency) is export {
    my ($host, $port) = parse-origin($base-url);
    my $limit = max(1, $concurrency);
    my $queue = Channel.new;
    $queue.send($_) for @jobs;
    $queue.close;

    my $results-channel = Channel.new;
    my @workers = (^min($limit, @jobs.elems)).map: {
        start {
            loop {
                my $job = $queue.poll;
                last unless $job.defined;
                $results-channel.send(run-single-job($host, $port, $job<job-id>, $job<timeout-milliseconds>));
            }
        }
    };

    await Promise.allof(@workers);
    $results-channel.close;
    $results-channel.list.sort(*<job-id>).List
}
