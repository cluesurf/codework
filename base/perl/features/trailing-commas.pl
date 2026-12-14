use v5.40;

my @colors = (
    "red",
    "green",
    "blue",
);

sub join_two(
    $first,
    $second,
) {
    return "$first-$second";
}

say scalar(@colors);
say join_two("red", "blue",);
