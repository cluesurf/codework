let compute-net-total = fun gross-amount discount-amount =>
  gross-amount - discount-amount
in
{
  discounted = compute-net-total 100 15,
  full-price = compute-net-total 40 0,
}
