class DIGIT_SEPARATOR_DEMO
feature
    is_one_million: BOOLEAN
        local
            million: INTEGER
        do
            million := 1_000_000
            Result := million = 1000000
        end
end
