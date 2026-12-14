# Spaces separate subtraction from hyphens inside kebab-case identifiers.
let
  compute-net-total =
    gross-amount: discount-amount: gross-amount - discount-amount;
in
assert compute-net-total 100 15 == 85;
assert compute-net-total 40 0 == 40;
{
  inherit compute-net-total;
  discounted = compute-net-total 100 15;
  full-price = compute-net-total 40 0;
}
