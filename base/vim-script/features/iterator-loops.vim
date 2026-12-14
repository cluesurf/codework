vim9script

const words = ['ant', 'bear', 'cat']
var total = 0
for word in words
    total += strlen(word)
endfor
echo total
