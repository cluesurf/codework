module [ends_sum]

ends_sum : List I64 -> I64
ends_sum = |xs|
    when xs is
        [] -> 0
        [only] -> only
        [first, .. as _middle, last] -> first + last

expect ends_sum([10, 20, 30, 5]) == 15
expect ends_sum([9]) == 9
expect ends_sum([]) == 0
