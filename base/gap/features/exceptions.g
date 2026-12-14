ParsePositive := function(text)
    local n;
    n := Int(text);
    if n = fail or n <= 0 then
        Error("expected positive integer");
    fi;
    return n;
end;

SafeParse := function(text)
    local res;
    res := CALL_WITH_CATCH(ParsePositive, [text]);
    if res[1] then return res[2]; fi;
    return 0;
end;

Print(SafeParse("-4"), " ", SafeParse("12"), "\n");
