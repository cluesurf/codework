vim9script

var base = 10

def AddBase(x: number): number
    return x + base
enddef

function! Caller()
    let l:base = 100
    return AddBase(5)
endfunction

echo Caller()
