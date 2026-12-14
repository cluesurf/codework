-- Compile and launch on GPU with explicit block geometry:
--   futhark cuda kernel-launches.fut
--   ./kernel-launches --default-group-size=4
entry scale_array [n] (data: [n]i64) (factor: i64) : [n]i64 =
  map (* factor) data

entry main : [8]i64 =
  scale_array [1, 2, 3, 4, 5, 6, 7, 8] 3
