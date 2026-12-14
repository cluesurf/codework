exact-half = 0.5
rough-three = ~3
exact-sum = 0.1 + 0.2

check:
  num-is-exact(exact-half) is true
  num-is-roughnum(rough-three) is true
  exact-sum is 3/10
  num-exact(~0.5) is 1/2
end
