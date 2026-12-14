sub addTenLocally(Int $amount is copy --> Int) {
    $amount = $amount + 10;
    $amount
}

my Int $price = 50;
my Int $updated = addTenLocally($price);
say "$updated, $price";
