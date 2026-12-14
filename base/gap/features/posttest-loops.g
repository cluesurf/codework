CountDigits := function(n)
    local digits;
    digits := 0;
    repeat
        n := QuoInt(n, 10);
        digits := digits + 1;
    until n = 0;
    return digits;
end;

Print(CountDigits(0), " ", CountDigits(2048), "\n");
