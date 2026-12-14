sub parsePositive(Str $text --> Int) {
    my Int $value = $text.Int;
    die "non-positive value: $value" if $value <= 0;
    $value
}

sub safePositive(Str $text --> Int) {
    try {
        return parsePositive($text);
        CATCH {
            default { return 0 }
        }
    }
}

say safePositive('12');
say safePositive('-4');
