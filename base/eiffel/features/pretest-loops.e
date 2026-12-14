class PRETEST_LOOP_DEMO
feature
    halvings (n: INTEGER): INTEGER
        local
            current_val: INTEGER
        do
            current_val := n
            from
                Result := 0
            until
                current_val <= 1
            loop
                current_val := current_val // 2
                Result := Result + 1
            end
        end
end
