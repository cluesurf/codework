NB. J9.4+ spawns OS worker threads (0 T. '') and dispatches tasks via t. returning pyxes.
0 T. ''
0 T. ''

sum =: +/

threaded_sum =: 4 : 0
  left_pyx =. sum t. '' x
  right_pyx =. sum t. '' y
  (> left_pyx) + (> right_pyx)
)

total =: 1 2 3 threaded_sum 4 5 6   NB. 21
ok =: total = 21
