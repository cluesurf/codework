class CHECKED_BOUNDS_DEMO
feature
    read_element (items: ARRAY [INTEGER]; index: INTEGER): INTEGER
        require
            valid_bounds: items.valid_index (index)
        do
            Result := items [index]
        end

    sample_read (index: INTEGER): INTEGER
        local
            items: ARRAY [INTEGER]
        do
            create items.make_filled (0, 0, 2)
            items [0] := 10; items [1] := 20; items [2] := 30
            Result := read_element (items, index)
        end
end
