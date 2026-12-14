use v5.40;

my $balanced_pattern = qr/\A(\((?:[^()]|(?1))*\))\z/;

sub balanced($text) {
    return $text =~ $balanced_pattern ? "true" : "false";
}

say balanced("(a(b(c)))");
say balanced("(a(b)");
