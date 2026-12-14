one sig Assignment {
  a, b, c: one Int
}

pred solve {
  (Assignment.a + Assignment.b + Assignment.c) in (1 + 2 + 3)
  #(Assignment.a + Assignment.b + Assignment.c) = 3
  Assignment.a < Assignment.b
  Assignment.b < Assignment.c
}

run solve for 4 Int
