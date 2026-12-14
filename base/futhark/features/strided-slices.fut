def every_second (numbers: [8]i64) : []i64 =
  numbers[1:7:2]

entry main : []i64 =
  every_second [0, 1, 2, 3, 4, 5, 6, 7]
