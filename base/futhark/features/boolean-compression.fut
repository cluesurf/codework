def compress [n] 't (mask: [n]bool) (values: [n]t) : []t =
  zip mask values
  |> filter (\(keep, _) -> keep)
  |> map (\(_, value) -> value)

entry main : ([]i64, []i64) =
  ( compress [true, false, true, false, true] [10, 20, 30, 40, 50]
  , compress [false, false, false] [1, 2, 3]
  )
