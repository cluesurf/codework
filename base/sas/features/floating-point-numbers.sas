data _null_;
    radius = 2.5;
    area = 3.141592653589793 * radius * radius;
    overflow_val = 1.0 / 0.0;
    indet_val = 0.0 / 0.0;
    put area= best16. overflow_val= indet_val=;
run;
