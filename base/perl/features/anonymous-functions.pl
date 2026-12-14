use v5.40;

sub make_adder($step) {
    return sub ($value) {
        return $value + $step;
    };
}

my $add_five = make_adder(5);
say $add_five->(7);
say make_adder(10)->(3);
