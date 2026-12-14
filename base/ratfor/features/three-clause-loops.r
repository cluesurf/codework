integer function sumPowers()
integer x, total
total = 0
for (x = 1; x < 100; x = x * 2) {
  total = total + x
}
return(total)
end
