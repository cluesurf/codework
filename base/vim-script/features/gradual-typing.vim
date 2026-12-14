vim9script

# Legacy untyped helper returns dynamic value across the Vim9 boundary
function! LoadRaw(flag)
    return a:flag ? 21 : 'bad'
endfunction

def DoubleCount(n: number): number
    return n * 2
enddef

echo DoubleCount(LoadRaw(true))
# DoubleCount(LoadRaw(false)) raises E1013 at the typed boundary
