format_fixed6 =: 3 : 0
  v =. y
  if. (| v) < 1e_12 do. v =. 0.0 end.
  raw =. ' ' -.~ 0j6 ": v
  raw =. '-' (I. raw = '_') } raw
  if. raw -: '-0.000000' do. '0.000000' else. raw end.
)

parse_matrices =: 3 : 0
  jtext =. '_' (I. y = '-') } y
  nums =. 0 ". jtext
  n =. <. 0 { nums
  cnt =. n * n
  left =. (n , n) $ (1 + i. cnt) { nums
  right =. (n , n) $ (1 + cnt + i. cnt) { nums
  n ; left ; right
)

multiply_matrices =: 3 : 0
  n =. > 0 { y
  left =. > 1 { y
  right =. > 2 { y
  prod =. left +/ . * right
  tr =. +/ (< 0 1) |: prod
  total_sum =. +/ , prod
  mid =. <. n % 2
  c00 =. (< 0 0) { prod
  cmid =. (< mid , mid) { prod
  clast =. (< (n - 1) , (n - 1)) { prod
  l0 =. 'size ' , ": n
  l1 =. 'trace ' , format_fixed6 tr
  l2 =. 'sum ' , format_fixed6 total_sum
  l3 =. 'corners ' , (format_fixed6 c00) , ' ' , (format_fixed6 cmid) , ' ' , (format_fixed6 clast)
  l0 ; l1 ; l2 ; l3
)
