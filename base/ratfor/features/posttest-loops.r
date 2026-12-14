integer function countDigits(n)
integer n, cur, digits
cur = n
digits = 0
repeat {
  cur = cur / 10
  digits = digits + 1
} until (cur == 0)
return(digits)
end
