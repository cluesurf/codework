my %ports = (
    http  => 80,
    https => 443,
    ssh   => 22,
);

sub lookupPort(Str $service --> Int) {
    %ports{$service}
}

say lookupPort('https');
say lookupPort('ssh');
