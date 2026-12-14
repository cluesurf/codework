%let MAX_RETRIES = 3;

data _null_;
    extra = 2;
    totalAttempts = &MAX_RETRIES + extra;
    put totalAttempts=;
run;
