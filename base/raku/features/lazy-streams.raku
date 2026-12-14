sub firstEvenNaturals(Int $count) {
    my $naturals = 1..Inf;
    $naturals.grep(* %% 2).head($count).Array
}

say firstEvenNaturals(4).raku;
