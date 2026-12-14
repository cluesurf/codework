%let a = 19;
%let b = 23;

proc lua;
    submit;
        local a = tonumber(sas.symget('a'))
        local b = tonumber(sas.symget('b'))
        sas.symput('sum_ab', tostring(a + b))
    endsubmit;
run;

%put sum_ab=&sum_ab;
