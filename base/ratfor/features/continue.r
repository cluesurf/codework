integer function sumPositive()
integer items(5), i, total
data items /3, -1, 4, -2, 5/
total = 0
for (i = 1; i <= 5; i = i + 1) {
  if (items(i) < 0) {
    next
  }
  total = total + items(i)
}
return(total)
end
