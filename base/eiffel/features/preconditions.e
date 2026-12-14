class SAFE_MATH
feature
    safe_div (a, b: INTEGER): INTEGER
        require
            non_zero_divisor: b /= 0
        do
            Result := a // b
        end

    guarded_div (a, b: INTEGER): INTEGER
        do
            if b /= 0 then
                Result := safe_div (a, b)
            end
        end
end
