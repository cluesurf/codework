sub runWithCleanup(Bool $should-fail, @log) {
    @log.push('open');
    LEAVE { @log.push('closed'); }
    die 'cleanup failure' if $should-fail;
}

my @ok-log;
runWithCleanup(False, @ok-log);
say @ok-log.join(', ');

my @fail-log;
try runWithCleanup(True, @fail-log);
say @fail-log.join(', ');
