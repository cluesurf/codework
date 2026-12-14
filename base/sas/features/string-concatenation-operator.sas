data _null_;
    length first last $ 10 full_name $ 25;
    first = 'Ada';
    last = 'Lovelace';
    full_name = trim(first) || ' ' || last;
    put full_name=;
run;
