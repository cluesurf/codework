class LOOP_INVARIANT_DEMO
feature
    sum_up_to (n: INTEGER): INTEGER
        require
            non_negative: n >= 0
        local
            i: INTEGER
        do
            from
                i := 0
                Result := 0
            invariant
                bounds: 0 <= i and i <= n
                partial_sum: Result = i * (i - 1) // 2
            until
                i = n
            loop
                Result := Result + i
                i := i + 1
            end
        ensure
            closed_form: Result = n * (n - 1) // 2
        end
end
