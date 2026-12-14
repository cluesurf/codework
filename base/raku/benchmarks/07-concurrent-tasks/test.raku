use code;

sub MAIN(Str $base-url, Str $jobs-file, Int $concurrency) {
    my @jobs;
    for $jobs-file.IO.lines -> $raw-line {
        my $trimmed = $raw-line.trim;
        next if $trimmed eq '' || $trimmed.starts-with('#');
        my ($job-id, $timeout-text) = $trimmed.words;
        @jobs.push({ job-id => $job-id, timeout-milliseconds => $timeout-text.Int });
    }

    my @results = run-concurrent-jobs($base-url, @jobs, $concurrency);
    my $completed = 0;
    my $failed = 0;
    my $checksum = 0;
    for @results -> %entry {
        say "{%entry<job-id>} {%entry<outcome>}";
        if %entry<ok> {
            $completed++;
            $checksum += %entry<value>;
        } else {
            $failed++;
        }
    }
    say "completed $completed failed $failed checksum $checksum";
}
