proc fcmp outlib=work.funcs.demo;
    subroutine swapValues(left, right);
        outargs left, right;
        saved = left;
        left = right;
        right = saved;
    endsub;
run;

options cmplib=work.funcs;
data _null_;
    alpha = 10; beta = 25;
    call swapValues(alpha, beta);
    put alpha= beta=;
run;
