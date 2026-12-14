data _null_;
    do divisor = 5, 0;
        /* Dividing by zero produces missing (.) which propagates through + 5 */
        result = (10 / divisor) + 5;
        put divisor= result= _error_=;
    end;
run;
