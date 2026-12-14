%macro platform_sep;
    %if &sysscp = WIN %then '\';
    %else '/';
%mend;

data _null_;
    sep = %platform_sep;
    put sep=;
run;
