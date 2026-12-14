vim9script

def RunWithCleanup(shouldFail: bool, log: list<string>): void
    try
        add(log, 'open')
        if shouldFail
            throw 'boom'
        endif
    finally
        add(log, 'closed')
    endtry
enddef

var log: list<string> = []
try
    RunWithCleanup(true, log)
catch
endtry
echo log
