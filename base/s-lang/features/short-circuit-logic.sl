% && and || short-circuit right-hand operands once the result is determined
private variable probe_count = 0;

define probe_side_effect()
{
   probe_count++;
   return 1;
}

define safe_divides(divisor, dividend)
{
   return (divisor != 0) && ((dividend mod divisor) == 0);
}

variable div_ok = safe_divides(0, 10);
variable or_ok = 1 || probe_side_effect();
vmessage("safe_divides(0, 10)=%d or_ok=%d probe_count=%d", div_ok, or_ok, probe_count);
