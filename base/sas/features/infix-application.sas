proc fcmp outlib=work.funcs.math;
    function divides(a, b);
        return(mod(b, a) eq 0);
    endsub;
run;

options cmplib=work.funcs;
data _null_;
    is_div = divides(3, 12);
    infix_check = (mod(12, 3) eq 0 and 12 gt 0);
    put is_div= infix_check=;
run;
