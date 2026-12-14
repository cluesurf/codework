integer function halvings(n)
integer n, cur, steps
cur = n
steps = 0
while (cur > 1) {
  cur = cur / 2
  steps = steps + 1
}
return(steps)
end
