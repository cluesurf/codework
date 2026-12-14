vim9script

def AddOne(x: number): number
    return x + 1
enddef

def Square(x: number): number
    return x * x
enddef

var ops: list<func(number): number> = [AddOne, Square]
var value = 3
for Fn in ops
    value = Fn(value)
endfor
echo value
