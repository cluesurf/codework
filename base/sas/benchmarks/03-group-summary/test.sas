%include "code.sas";

data work.observations;
    length category $16;
    input category $ value;
    datalines;
alpha 10.0
alpha 12.0
alpha 14.0
alpha 16.0
alpha 18.0
beta 2.0
beta 4.0
beta 6.0
beta 8.0
gamma 100.0
gamma 100.0
gamma 106.0
;
run;

%group_summary(input_dataset=work.observations, out_dataset=work.group_stats);

data _null_;
    set work.group_stats;
    file print;
    if category = "alpha" and (count ne 5 or abs(mean_value - 14.0) > 1e-5 or abs(median_value - 14.0) > 1e-5) then abort cancel 1;
    if category = "beta" and (count ne 4 or abs(mean_value - 5.0) > 1e-5 or abs(median_value - 5.0) > 1e-5) then abort cancel 1;
    if category = "gamma" and (count ne 3 or abs(mean_value - 102.0) > 1e-5 or abs(median_value - 100.0) > 1e-5) then abort cancel 1;
    put category $16. " " count best8. " " mean_value 12.6 " " median_value 12.6 " " stddev_value 12.6;
run;
