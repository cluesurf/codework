data work.hello / pgm=work.hello_pgm;
    put 'Hello, Ada!';
run;

data pgm=work.hello_pgm;
run;
