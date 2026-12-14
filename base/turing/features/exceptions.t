const NON_POSITIVE_ERR : int := 101

function parsePositive (text : string) : int
    var value : int := strint (text)
    if value <= 0 then
        quit : NON_POSITIVE_ERR
    end if
    result value
end parsePositive

function parseWithFallback (text : string) : int
    handler (excCode)
        if excCode = NON_POSITIVE_ERR then
            result 0
        end if
    end handler
    result parsePositive (text)
end parseWithFallback

put parseWithFallback ("-4"), " ", parseWithFallback ("12")
