vim9script

def MakeAdder(step: number): func(number): number
    return (x: number): number => x + step
enddef

var AddFive = MakeAdder(5)
echo AddFive(7)
