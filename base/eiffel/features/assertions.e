class ASSERTION_DEMO
feature
    positive_ratio (numerator, denominator: REAL_64): REAL_64
        do
            check
                positive_denominator: denominator > 0.0
            end
            Result := numerator / denominator
        end
end
