class Report {
    has Int $.compute-count = 0;
    has Str $!summary;

    method summary(--> Str) {
        $!summary //= do {
            $!compute-count += 1;
            'total=42'
        };
    }
}

my $report = Report.new;
say $report.compute-count;
say $report.summary;
say $report.summary;
say $report.compute-count;
