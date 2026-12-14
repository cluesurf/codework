%macro DECLARE_COUNTER(name);
    counter_&name = 0;
%mend;

data _null_;
    %DECLARE_COUNTER(hits)
    counter_hits + 1;
    put counter_hits=;
run;
