vim9script

const items = [3, -1, 4, -2, 5]
var total = 0
for n in items
    if n < 0
        continue
    endif
    total += n
endfor
echo total
