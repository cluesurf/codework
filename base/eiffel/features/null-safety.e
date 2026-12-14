class NULL_SAFETY_DEMO
feature
    find_city (code: STRING): detachable STRING
        do
            if code ~ "BKY" then
                Result := "Berkeley"
            end
        end

    city_or_unknown (code: STRING): STRING
        do
            if attached find_city (code) as city then
                Result := city
            else
                Result := "unknown"
            end
        end
end
