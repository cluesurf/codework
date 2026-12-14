def replicate_by_counts [n] 't (counts: [n]i64) (values: [n]t) : []t =
  let (kept_counts, kept_values) =
    unzip (filter (\(c, _) -> c > 0) (zip counts values))
  let ends = scan (+) 0 kept_counts
  let total = reduce (+) 0 kept_counts
  let starts = map2 (-) ends kept_counts
  let flags = scatter (replicate total 0i64) starts (map (\_ -> 1i64) starts)
  let owners = map (\k -> k - 1) (scan (+) 0 flags)
  in map (\idx -> kept_values[idx]) owners

entry main : ([]u8, []i64) =
  ( replicate_by_counts [2, 0, 3] "abc"
  , replicate_by_counts [1, 2] [5, 9]
  )
