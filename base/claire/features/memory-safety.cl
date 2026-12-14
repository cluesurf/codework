[sumSlice(nums:list<integer>) : integer ->
  let total := 0 in
    (for x in nums total :+ x,
     total)]

[main() : void ->
  let owned := list<integer>(1, 2, 3),
      before := sumSlice(owned) in
    (owned :add 4,
     printf("before=~A after=~A\n", before, sumSlice(owned)))]
