pub struct SliceSum {
  pub fn sum_slice(values :: [i64]) -> i64 {
    List.fold(values, 0, fn (x, acc) -> acc + x)
  }

  pub fn main(_args :: [String]) -> u8 {
    nums = [10, 20, 30]
    total = sum_slice(nums)
    updated = nums ++ [total]
    "#{total}, #{List.length(updated)}" |> IO.puts()
    0
  }
}
