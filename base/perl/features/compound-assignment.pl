use v5.40;

sub bump_slot($counts, $get_index) {
    $counts->[$get_index->()] += 5;
}

my @counts = (10, 20);
my $call_counter = 0;
my $get_index = sub () {
    $call_counter += 1;
    return 1;
};

bump_slot(\@counts, $get_index);
say join(", ", @counts);
say $call_counter;
