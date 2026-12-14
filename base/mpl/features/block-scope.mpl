fn scopedTotals() -> (Int, Int) {
  let total: Int = 10;
  let mut innerTotal: Int = 0;
  {
    let total: Int = 25;
    innerTotal = total;
  }
  return (innerTotal, total); // (25, 10)
}
