vim9script

def RecordSign(n: number, log: list<string>): void
    if n > 0
        add(log, 'pos')
    elseif n == 0
        add(log, 'zero')
    else
        add(log, 'neg')
    endif
enddef

var log: list<string> = []
RecordSign(-3, log)
echo log
