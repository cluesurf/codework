sub connect(Str :$host!, Int :$port!, Bool :$tls! --> Str) {
    my Str $scheme = $tls ?? 'https' !! 'http';
    "$scheme://$host:$port"
}

say connect(tls => True, port => 443, host => 'example.com');
