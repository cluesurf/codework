|| Pure immutable values eliminate dangling pointers and data races statically
values :: [num]
values = [10, 20, 30]

slice_sum :: num
slice_sum = sum (take 2 values)

extended :: [num]
extended = values ++ [40]

report :: (num, [num], [num])
report = (slice_sum, values, extended)
