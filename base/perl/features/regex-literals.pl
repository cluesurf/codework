use v5.40;

my $semver = qr/^\d+\.\d+\.\d+$/;

sub matches($text) {
    return $text =~ $semver ? "true" : "false";
}

say matches("1.4.2");
say matches("v1.4");
