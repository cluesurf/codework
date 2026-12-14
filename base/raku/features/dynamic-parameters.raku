my Int $*current-tax = 5;

sub applyTax(Int $price --> Int) {
    $price + $*current-tax
}

say applyTax(100);
{
    my Int $*current-tax = 12;
    say applyTax(100);
}
say applyTax(100);
