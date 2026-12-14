vim9script

def ApplyTwice(Fn: func(number): number, value: number): number
    return Fn(Fn(value))
enddef

echo ApplyTwice((x: number): number => x + 3, 4)
