use v5.40;

sub first_even(@numbers) {
    for my $value (@numbers) {
        return $value if $value % 2 == 0;
    }
    return -1;
}

say first_even(1, 3, 8, 10);
say first_even(1, 3, 5);
