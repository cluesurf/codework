class DynamicProxy {
    method FALLBACK(Str $method-name, *@arguments --> Str) {
        "called:$method-name({@arguments.join(', ')})"
    }
}

my $proxy = DynamicProxy.new;
say $proxy.fetchUser(42);
say $proxy.ping();
