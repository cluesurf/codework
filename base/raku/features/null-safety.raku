sub findCity(Str:D $code --> Str) {
    $code eq 'BKY' ?? 'Berkeley' !! Str
}

sub cityOrUnknown(Str:D $code --> Str:D) {
    findCity($code) // 'unknown'
}

say cityOrUnknown('BKY');
say cityOrUnknown('ZZZ');
