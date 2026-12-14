public subroutine of_record_sign (long al_n, ref string as_log[]);
long ll_next = UpperBound(as_log) + 1

IF al_n > 0 THEN
    as_log[ll_next] = "pos"
ELSEIF al_n = 0 THEN
    as_log[ll_next] = "zero"
ELSE
    as_log[ll_next] = "neg"
END IF
end subroutine
