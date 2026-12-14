module [first_even]

first_even : List I64 -> I64
first_even = |nums|
    when nums is
        [] -> return -1
        [head, .. as tail] ->
            if head % 2 == 0 then
                return head
            else
                first_even(tail)

expect first_even([1, 3, 8, 10]) == 8
expect first_even([1, 3, 5]) == -1
