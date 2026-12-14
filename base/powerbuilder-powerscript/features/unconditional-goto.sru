public function string of_process (boolean ab_ok1, boolean ab_ok2);
string ls_status = "failed"

IF NOT ab_ok1 THEN GOTO cleanup
IF NOT ab_ok2 THEN GOTO cleanup
ls_status = "completed"

cleanup:
RETURN ls_status + ":cleaned"
end function
