public function long of_fib (long al_n);
IF al_n <= 1 THEN RETURN al_n
RETURN of_fib(al_n - 1) + of_fib(al_n - 2)
end function

public function long of_profile_fib ();
long ll_result
TraceOpen("fib-profile.pbp", Clock!)
TraceEnableActivity(ActRoutine!)
TraceBegin("fib30")
ll_result = of_fib(30)
TraceEnd()
TraceClose()
RETURN ll_result
end function
