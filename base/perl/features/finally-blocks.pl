use v5.40;
no warnings "experimental::try";

sub run_with_cleanup($should_fail, $log) {
    try {
        push @$log, "open";
        die "operation failed\n" if $should_fail;
    }
    catch ($error) {
        die $error;
    }
    finally {
        push @$log, "closed";
    }
}

my @ok_log;
run_with_cleanup(false, \@ok_log);
say join(", ", @ok_log);

my @fail_log;
try { run_with_cleanup(true, \@fail_log); } catch ($error) {}
say join(", ", @fail_log);
