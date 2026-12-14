class ANONYMOUS_FUNCTION_DEMO
feature
    make_adder (step: INTEGER): FUNCTION [INTEGER, INTEGER]
        do
            Result := agent (x, s: INTEGER): INTEGER
                do
                    Result := x + s
                end (?, step)
        end

    run: INTEGER
        local
            add_five: FUNCTION [INTEGER, INTEGER]
        do
            add_five := make_adder (5)
            Result := add_five.item ([7])
        end
end
