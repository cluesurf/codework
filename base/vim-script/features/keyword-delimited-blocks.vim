vim9script

def ClassifySign(n: number): string
    if n > 0
        return 'positive'
    elseif n < 0
        return 'negative'
    else
        return 'zero'
    endif
enddef

echo [ClassifySign(4), ClassifySign(-2), ClassifySign(0)]
