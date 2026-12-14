use v5.40;

sub extract_usd($text) {
    my @amounts = $text =~ /(?<=\$)\d+(?= USD)/g;
    return @amounts;
}

say join(", ", extract_usd("price \$45 USD or €30 EUR"));
say scalar(extract_usd("price \$45 CAD"));
