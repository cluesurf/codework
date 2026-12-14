probeCount := 0;

SafeDivides := function(divisor, dividend)
    return divisor <> 0 and (dividend mod divisor = 0);
end;

ProbeSideEffect := function()
    probeCount := probeCount + 1;
    return true;
end;

Print(SafeDivides(0, 10), "\n");
Print(true or ProbeSideEffect(), "\n");
Print(probeCount, "\n");
