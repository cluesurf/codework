|| Every Miranda binding is immutable by default with no in-place mutation
base :: num
base = 10

next :: num
next = base + 5

|| State updates derive new values rather than mutating a variable
step :: num -> num
step counter = counter + 1

counter_final :: num
counter_final = step (step 0)
