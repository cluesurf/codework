class ABS_DEMO
feature
    abs_val (x: INTEGER): INTEGER
        do
            if x < 0 then
                Result := -x
            else
                Result := x
            end
        ensure
            non_negative: Result >= 0
            matches_magnitude: Result = x or Result = -x
        end
end
