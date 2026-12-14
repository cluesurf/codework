vim9script

var callCounter = 0

def GetIndex(): number
    callCounter += 1
    return 1
enddef

def BumpSlot(counts: list<number>, IndexFn: func(): number): list<number>
    counts[IndexFn()] += 5
    return counts
enddef

echo [BumpSlot([10, 20, 30], GetIndex), callCounter]
