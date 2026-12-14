data _null_;
    n = 0;
    digits = 0;
    do until (n = 0);
        n = int(n / 10);
        digits + 1;
    end;
    put digits=;
run;
