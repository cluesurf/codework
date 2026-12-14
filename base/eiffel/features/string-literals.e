class STRING_LITERAL_DEMO
feature
    check_greeting: BOOLEAN
        local
            greeting: STRING
        do
            greeting := "Hello, %"world%"%N"
            Result := greeting.has ('"') and greeting [greeting.count] = '%N'
        end
end
