class HIGHER_ORDER_DEMO
feature
    apply_twice (fn: FUNCTION [INTEGER, INTEGER]; value: INTEGER): INTEGER
        do
            Result := fn.item ([fn.item ([value])])
        end

    run: INTEGER
        local
            add_three: FUNCTION [INTEGER, INTEGER]
        do
            add_three := agent (x: INTEGER): INTEGER do Result := x + 3 end
            Result := apply_twice (add_three, 4)
        end
end
