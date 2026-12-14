%include "code.sas";

%prime_sieve(limit=10, out_dataset=work.sieve_small);
%prime_sieve(limit=10000, out_dataset=work.sieve_medium);

data _null_;
    set work.sieve_small;
    file print;
    if count ne 4 or last_prime ne 7 or prime_sum ne 17 then do;
        put "FAIL N=10 got " count last_prime prime_sum;
        abort cancel 1;
    end;
    put count best12. " " last_prime best12. " " prime_sum best20.;
run;

data _null_;
    set work.sieve_medium;
    file print;
    if count ne 1229 or last_prime ne 9973 or prime_sum ne 5736396 then do;
        put "FAIL N=10000 got " count last_prime prime_sum;
        abort cancel 1;
    end;
    put count best12. " " last_prime best12. " " prime_sum best20.;
run;
