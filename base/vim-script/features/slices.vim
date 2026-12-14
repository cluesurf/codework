vim9script

const items = [10, 20, 30, 40, 50]
const middle = slice(items, 1, 4)
var total = 0
for n in middle
    total += n
endfor
echo total
