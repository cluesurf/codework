vim9script

def TailPair(items: list<number>): list<number>
    return [items[-1], items[-2]]
enddef

echo TailPair([10, 20, 30, 40, 50])
