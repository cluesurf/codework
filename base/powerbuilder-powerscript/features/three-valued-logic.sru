public function long of_count_non_ten_bonus ();
long ll_null, ll_matched
boolean lb_eq_unknown

SetNull(ll_null)
lb_eq_unknown = IsNull(ll_null = ll_null)
// Embedded SQL uses three-valued logic: NULL = NULL is UNKNOWN,
// (NULL OR TRUE) is TRUE, (NULL AND FALSE) is FALSE, and <> 10 excludes NULL
SELECT COUNT(*)
    INTO :ll_matched
    FROM bonuses
    WHERE bonus <> 10
    USING SQLCA;
IF lb_eq_unknown THEN RETURN ll_matched
RETURN -1
end function
