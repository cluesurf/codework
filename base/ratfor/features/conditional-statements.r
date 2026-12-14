subroutine recordSign(n, logBuf, count)
integer n, count
character*4 logBuf(10)
count = count + 1
if (n > 0) {
  logBuf(count) = 'pos'
} else if (n == 0) {
  logBuf(count) = 'zero'
} else {
  logBuf(count) = 'neg'
}
return
end
