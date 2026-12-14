use v5.40;

# Elements of @_ alias the caller's arguments directly.
sub swap_values {
    ($_[0], $_[1]) = ($_[1], $_[0]);
}

my ($alpha, $beta) = (10, 25);
swap_values($alpha, $beta);
say "$alpha, $beta";

my ($first, $second) = (-1, 4);
swap_values($first, $second);
say "$first, $second";
