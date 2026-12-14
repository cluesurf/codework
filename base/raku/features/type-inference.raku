# Raku uses gradual typing: omitted annotations infer runtime value types
# while keeping local bindings concise without redundant type signatures.
sub sum-doubled {
    my @numbers = 1, 2, 3;
    my @doubled = @numbers.map(* * 2);
    my $total   = @doubled.sum;
    $total
}

say sum-doubled();
