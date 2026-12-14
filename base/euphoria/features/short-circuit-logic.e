integer probe_count = 0

function probe_side_effect()
    probe_count += 1
    return 1
end function

function safe_divides(integer divisor, integer dividend)
    if divisor != 0 and remainder(dividend, divisor) = 0 then
        return 1
    end if
    return 0
end function

integer zero_ok = safe_divides(0, 10)
integer skipped = 0
if 1 or probe_side_effect() then
    skipped = 1
end if
printf(1, "Safe=%d ProbeCount=%d\n", {zero_ok, probe_count})
