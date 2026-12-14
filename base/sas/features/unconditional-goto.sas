data _null_;
    ok1 = 1;
    ok2 = 0;
    status = 'completed';
    if not ok1 then goto cleanup;
    if not ok2 then do;
        status = 'failed';
        goto cleanup;
    end;
    put 'never reached';
    cleanup:
        put 'cleanup ran:' status=;
run;
