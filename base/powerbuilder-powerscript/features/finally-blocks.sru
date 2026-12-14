public subroutine of_run_with_cleanup (boolean ab_should_fail, ref string as_log[]);
TRY
    as_log[UpperBound(as_log) + 1] = "open"
    IF ab_should_fail THEN
        runtimeerror le_err
        le_err = CREATE runtimeerror
        THROW le_err
    END IF
FINALLY
    as_log[UpperBound(as_log) + 1] = "closed"
END TRY
end subroutine
