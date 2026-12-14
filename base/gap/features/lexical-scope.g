base := 10;

AddBase := function(x)
    return x + base;
end;

RunCaller := function()
    local base;
    base := 100;
    return AddBase(5);
end;

Print(RunCaller(), "\n");
