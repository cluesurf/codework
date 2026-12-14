data _null_;
    greeting = 'Hello, "world"' || '0A'x;
    has_lf = (substr(greeting, length(greeting), 1) = '0A'x);
    put greeting= has_lf=;
run;
