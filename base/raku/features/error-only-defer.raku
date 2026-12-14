sub create-resource(Bool $should-fail, @log) {
    my Str $resource = 'handle-1';
    @log.push("acquired:$resource");
    UNDO { @log.push("rollback:$resource"); }
    die 'allocation failed' if $should-fail;
    $resource
}

my @ok-log;
my $handle = create-resource(False, @ok-log);
say "$handle | {@ok-log.join(', ')}";

my @fail-log;
try create-resource(True, @fail-log);
say @fail-log.join(', ');
