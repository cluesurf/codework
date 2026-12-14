vim9script

const MAX_RETRIES = 3

def TotalAttempts(extra: number): number
    return MAX_RETRIES + extra
enddef

echo TotalAttempts(2)
