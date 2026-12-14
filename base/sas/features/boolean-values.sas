data _null_;
    isReady = 1;
    hasError = 0;
    ok = (isReady and not hasError);
    blocked = (not isReady or hasError);
    put ok= blocked=;
run;
