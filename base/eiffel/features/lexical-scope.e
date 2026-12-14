class LEXICAL_SCOPE_DEMO
feature
    base: INTEGER = 10

    add_base (x: INTEGER): INTEGER
        do
            Result := x + base
        end

    run_caller: INTEGER
        local
            local_base: INTEGER
        do
            local_base := 100
            Result := add_base (5)
        end
end
