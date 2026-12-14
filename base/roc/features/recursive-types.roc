module [IntList, sum_list]

IntList : [Empty, Cons I64 IntList]

sum_list : IntList -> I64
sum_list = |list|
    when list is
        Empty -> 0
        Cons(head, tail) -> head + sum_list(tail)

expect sum_list(Cons(1, Cons(2, Cons(3, Empty)))) == 6
expect sum_list(Empty) == 0
