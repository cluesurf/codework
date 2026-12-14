vim9script

def ParsePositive(text: string): number
    var n = str2nr(text)
    if n <= 0
        throw 'non-positive input'
    endif
    return n
enddef

def ParseOrZero(text: string): number
    try
        return ParsePositive(text)
    catch /^non-positive/
        return 0
    endtry
enddef

echo [ParseOrZero('-4'), ParseOrZero('12')]
