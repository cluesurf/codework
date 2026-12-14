my @colors = (
    'red',
    'green',
    'blue',
);

sub joinTwo(
    Str $first,
    Str $second,
) {
    "$first-$second"
}

say @colors.elems;
say joinTwo('red', 'blue',);
