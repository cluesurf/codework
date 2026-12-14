use v5.40;

sub process($ok1, $ok2) {
    my $status = "ok";
    if (!$ok1) {
        $status = "err1";
        goto CLEANUP;
    }
    if (!$ok2) {
        $status = "err2";
        goto CLEANUP;
    }
    CLEANUP:
    return "$status+cleaned";
}

say process(true, true);
say process(false, true);
