sub compute-net-total(Numeric $gross-amount, Numeric $discount-amount --> Numeric) {
    $gross-amount - $discount-amount
}

say compute-net-total(100, 15);
say compute-net-total(40, 0);
