class FLOAT_DEMO
feature
    circle_area (radius: REAL_64): REAL_64
        do
            Result := 3.141592653589793 * radius * radius
        end

    check_ieee: BOOLEAN
        local
            inf_val, nan_val: REAL_64
        do
            inf_val := 1.0 / 0.0
            nan_val := 0.0 / 0.0
            Result := inf_val.is_positive_infinity and (nan_val /= nan_val)
        end
end
