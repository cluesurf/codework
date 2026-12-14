my $port := 8080;
my $next-port := $port + 1;
say $next-port;

try {
    $port = 9090;
    CATCH {
        when X::Assignment::RO { say 'immutable binding rejected' }
    }
}
