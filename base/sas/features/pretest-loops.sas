data _null_;
    n = 1;
    steps = 0;
    do while (n > 1);
        n = int(n / 2);
        steps + 1;
    end;
    put steps=;
run;
