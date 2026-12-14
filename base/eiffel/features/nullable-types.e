class NULLABLE_TYPES_DEMO
feature
    find_nick (id: INTEGER): detachable STRING
        do
            if id = 1 then
                Result := "ada"
            end
        end

    nick_length (id: INTEGER): INTEGER
        do
            if attached find_nick (id) as nick then
                Result := nick.count
            else
                Result := 0
            end
        end
end
