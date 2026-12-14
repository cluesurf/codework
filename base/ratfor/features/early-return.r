integer function firstEven(nums, n)
integer n, nums(n), i
for (i = 1; i <= n; i = i + 1) {
  if (mod(nums(i), 2) == 0) {
    return(nums(i))
  }
}
return(-1)
end
