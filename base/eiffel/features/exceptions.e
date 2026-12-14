class EXCEPTION_DEMO
inherit
    EXCEPTIONS
feature
    parse_positive (text: STRING): INTEGER
        do
            Result := text.to_integer
            if Result <= 0 then
                raise ("non-positive")
            end
        end

    parse_or_zero (text: STRING): INTEGER
        local
            failed: BOOLEAN
        do
            if not failed then
                Result := parse_positive (text)
            else
                Result := 0
            end
        rescue
            failed := True
            retry
        end
end
