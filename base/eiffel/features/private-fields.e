class SECRET_COUNTER
create
    make
feature {NONE}
    count: INTEGER

feature
    make
        do
            count := 0
        end

    next: INTEGER
        do
            count := count + 1
            Result := count
        end
end
