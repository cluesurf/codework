proc proto package=work.clib.libc;
    link "/usr/lib/libc.so.6";
    int abs(int value);
run;

options cmplib=work.clib;
data _null_;
    a = abs(-42);
    b = abs(17);
    put a= b=;
run;
