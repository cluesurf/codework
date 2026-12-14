proc fcmp outlib=work.funcs.city;
    function findCity(code $) $ 16;
        if code = 'BKY' then return('Berkeley');
        return('');
    endsub;
run;

options cmplib=work.funcs;
data _null_;
    city1 = coalescec(findCity('BKY'), 'unknown');
    city2 = coalescec(findCity('ZZZ'), 'unknown');
    put city1= city2=;
run;
