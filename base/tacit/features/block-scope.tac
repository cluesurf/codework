unit BlockScope {
  export public scoped_totals : Unit -> (Int, Int) =
    lambda _. {
      let total = 10 in
      let inner_total = {
        let total = 25 in
        total
      } in
      (inner_total, total)
    };
}
