data _null_;
    array temps{-2:2} (-10, -5, 0, 5, 10);
    total = temps{-2} + temps{2};
    put total=;
run;
