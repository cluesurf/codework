data _null_;
    expr = '6 * 7';
    result = input(resolve('%sysevalf(' || strip(expr) || ')'), best12.);
    put result=;
run;
