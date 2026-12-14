data _null_;
    total = 0;
    do i = 1 to 5 by 1;
        total + i ** 2;
    end;
    put total=;
run;
