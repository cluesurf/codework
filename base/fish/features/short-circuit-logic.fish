set -g probe_count 0

function safe_divides --argument-names divisor dividend
    test $divisor -ne 0 && test (math "$dividend % $divisor") -eq 0
end

function probe_side_effect
    set -g probe_count (math "$probe_count + 1")
    return 0
end

safe_divides 0 10; echo "divides status=$status"
true || probe_side_effect
echo "probe_count=$probe_count"
