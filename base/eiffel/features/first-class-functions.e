class FIRST_CLASS_FUNCTIONS_DEMO
feature
    add_one (x: INTEGER): INTEGER do Result := x + 1 end
    square (x: INTEGER): INTEGER do Result := x * x end

    apply_pipeline: INTEGER
        local
            ops: ARRAY [FUNCTION [INTEGER, INTEGER]]
        do
            ops := <<agent add_one, agent square>>
            Result := 3
            across ops as op loop
                Result := op.item.item ([Result])
            end
        end
end
