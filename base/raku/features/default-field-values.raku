class ServerOptions {
    has Str  $.host = 'localhost';
    has Int  $.port = 8080;
    has Bool $.tls  = False;
}

my $options = ServerOptions.new(port => 9000);
say "host={$options.host} port={$options.port} tls={$options.tls}";
