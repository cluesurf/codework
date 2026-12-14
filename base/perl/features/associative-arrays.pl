use v5.40;

sub lookup_updated_score($name) {
    my %scores = (
        ada => 95,
        lin => 88,
        sam => 91,
    );
    $scores{lin} = 92;
    return $scores{$name};
}

say lookup_updated_score("lin");
say lookup_updated_score("ada");
