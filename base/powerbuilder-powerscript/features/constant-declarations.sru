constant long MAX_RETRIES = 3

public function long of_total_attempts (long al_extra);
RETURN MAX_RETRIES + al_extra
end function

long ll_attempts = of_total_attempts(2)
