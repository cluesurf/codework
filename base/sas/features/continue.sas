data _null_;
    array items{5} (3, -1, 4, -2, 5);
    total = 0;
    do i = 1 to 5;
        if items{i} < 0 then continue;
        total + items{i};
    end;
    put total=;
run;
