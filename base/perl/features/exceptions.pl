use v5.40;

sub parse_positive($text) {
    die "not an integer\n" unless $text =~ /\A-?\d+\z/;
    my $value = int($text);
    die "must be positive\n" if $value <= 0;
    return $value;
}

sub safe_positive($text) {
    try {
        return parse_positive($text);
    }
    catch ($error) {
        return 0;
    }
}

say safe_positive("12");
say safe_positive("-4");
