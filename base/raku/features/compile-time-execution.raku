sub factorial(Int $n --> Int) {
    [*] 1..$n
}

constant FACT_6 = BEGIN factorial(6);

say FACT_6;
