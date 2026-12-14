unit Pricing {
  export public line_total : Int -> Int -> Int =
    lambda unit_price. lambda quantity. @mul unit_price quantity;

  -- Type-checked at compile time: 45; line_total "15" 3 is rejected.
  export public total : Int =
    line_total 15 3;
}
