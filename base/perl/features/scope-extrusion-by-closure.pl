use v5.40;

sub make_adder($offset) {
    return sub ($value) {
        return $value + $offset;
    };
}

my $add_seven = make_adder(7);
my $add_ten = make_adder(10);

say $add_seven->(5);
say $add_ten->(5);
