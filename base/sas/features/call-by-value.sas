proc fcmp outlib=work.funcs.demo;
    function addTenLocally(amount);
        amount = amount + 10;
        return(amount);
    endsub;
run;

options cmplib=work.funcs;
data _null_;
    price = 50;
    updated = addTenLocally(price);
    put updated= price=;
run;
