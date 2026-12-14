data _null_;
    array nums{0:2} (10, 20, 30);
    valid = nums{2};
    put valid=;
    /* Accessing nums{5} traps with ERROR: Array subscript out of range */
    oob = nums{5};
run;
