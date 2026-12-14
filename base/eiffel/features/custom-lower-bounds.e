class CUSTOM_BOUNDS_DEMO
feature
    edge_sum: INTEGER
        local
            temps: ARRAY [INTEGER]
        do
            create temps.make_filled (0, -2, 2)
            temps [-2] := -10; temps [-1] := -5; temps [0] := 0
            temps [1] := 5; temps [2] := 10
            Result := temps [-2] + temps [2]
        end
end
