use v5.40;

sub add_ten_locally($amount) {
    $amount = $amount + 10;
    return $amount;
}

my $price = 50;
my $updated = add_ten_locally($price);
say "$updated, $price";

my $zero = 0;
say add_ten_locally($zero), ", $zero";
