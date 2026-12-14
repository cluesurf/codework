class NULL_LITERAL_DEMO
feature
    display_name (nickname: detachable STRING): STRING
        do
            if attached nickname as present then
                Result := present
            else
                Result := "guest"
            end
        end

    default_label: STRING
        local
            nickname: detachable STRING
        do
            nickname := Void
            Result := display_name (nickname)
        end
end
