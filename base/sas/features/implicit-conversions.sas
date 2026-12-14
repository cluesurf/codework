data _null_;
    meters = 5;
    /* Numeric value is implicitly converted to character during concatenation */
    distance_label = strip(meters) || 'm';
    put distance_label=;
run;
