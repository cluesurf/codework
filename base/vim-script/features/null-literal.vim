vim9script

def DisplayName(nickname: any): string
    if nickname == null
        return 'guest'
    endif
    return string(nickname)
enddef

var nickname: any = null
echo DisplayName(nickname)
