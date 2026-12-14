use v5.40;

sub resolve_timeout($timeout) {
    return $timeout // 30;
}

say resolve_timeout(undef);
say resolve_timeout(0);
say resolve_timeout(10);
