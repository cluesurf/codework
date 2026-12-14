[firstEven(nums:list<integer>) : integer ->
  let found := -1 in
    (for n in nums
       (if (n mod 2 = 0) (found := n, break())),
     found)]
