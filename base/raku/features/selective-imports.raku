module Stats {
    sub min(Int $a, Int $b --> Int) is export(:min) { $a < $b ?? $a !! $b }
    sub max(Int $a, Int $b --> Int) is export(:max) { $a > $b ?? $a !! $b }
    sub abs(Int $x --> Int)         is export(:abs) { $x < 0 ?? -$x !! $x }
}

{
    import Stats :min, :max;
    say min(3, 7);
    say max(3, 7);
    # Stats's :abs export is omitted from this lexical scope
}
