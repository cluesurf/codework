class SHORT_CIRCUIT_DEMO
feature
    probe_count: INTEGER

    safe_divides (divisor, dividend: INTEGER): BOOLEAN
        do
            Result := divisor /= 0 and then (dividend \\ divisor = 0)
        end

    probe_side_effect: BOOLEAN
        do
            probe_count := probe_count + 1
            Result := True
        end

    verify_short_circuit: BOOLEAN
        local
            a, b: BOOLEAN
        do
            a := safe_divides (0, 10)
            b := True or else probe_side_effect
            Result := (not a) and b and (probe_count = 0)
        end
end
