open util/integer

one sig Solution {
  x: one Int,
  y: one Int
}

pred solve {
  Solution.x >= 1 and Solution.x <= 5
  Solution.y >= 1 and Solution.y <= 5
  add[Solution.x, Solution.y] = 7
  Solution.x < Solution.y
}

run solve for 5 Int
