use v5.40;
use subs qw(connect);

sub connect(%options) {
    my $scheme = $options{tls} ? "https" : "http";
    return "$scheme://$options{host}:$options{port}";
}

say connect(tls => true, port => 443, host => "example.com");
