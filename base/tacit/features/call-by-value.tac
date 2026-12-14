unit CallByValue {
  export public add_ten_locally : Int -> Int =
    lambda amount.
      let amount = @add amount 10 in
      amount;

  -- Evaluates to (60, 50): price remains unchanged at 50.
  export public check : Unit -> (Int, Int) =
    lambda _.
      let price = 50 in
      let updated = add_ten_locally price in
      (updated, price);
}
