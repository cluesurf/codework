class BOUNDS_CHECK_DEMO
feature
    read_at (nums: ARRAY [INTEGER]; index: INTEGER): INTEGER
        require
            in_range: nums.valid_index (index)
        do
            Result := nums [index]
        end

    demo: INTEGER
        local
            nums: ARRAY [INTEGER]
        do
            create nums.make_filled (0, 0, 2)
            nums [0] := 10; nums [1] := 20; nums [2] := 30
            Result := read_at (nums, 2)
        end
end
