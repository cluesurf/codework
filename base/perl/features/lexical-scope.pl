use v5.40;

my $base = 10;

sub add_base($x) {
    return $x + $base;
}

sub call_with_shadow() {
    my $base = 100;
    return add_base(5);
}

say call_with_shadow();
