class MULTILINE_STRING_DEMO
feature
    address: STRING
        do
            Result := "[
                Line 1
                Line 2
            ]"
        end
end
