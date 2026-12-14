data _null_;
    length label $ 6 row $ 20;
    label = 'pi';
    value = 3.14159;
    row = put(label, -$6.) || ' ' || put(value, 4.2);
    put row=;
run;
