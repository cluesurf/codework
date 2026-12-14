sub circleArea(Numeric $radius --> Numeric) {
    my $π = 3.14159;
    my $δ = $radius * $radius;
    $π * $δ
}

say circleArea(2);
say circleArea(1);
