%macro MAX_VALUE(a, b);
    (ifn((&a) > (&b), (&a), (&b)))
%mend;

data _null_;
    r1 = %MAX_VALUE(10, 25);
    r2 = %MAX_VALUE(3 + 4, 6);
    put r1= r2=;
run;
