expanded class POINT_STRUCT
feature
    x: INTEGER
    set_x (v: INTEGER) do x := v end
end

class POINT_CLASS
feature
    x: INTEGER
    set_x (v: INTEGER) do x := v end
end

class COPY_VS_ALIAS
feature
    compare: TUPLE [struct_x, class_x: INTEGER]
        local
            orig_s, copy_s: POINT_STRUCT
            orig_c, copy_c: POINT_CLASS
        do
            orig_s.set_x (1); copy_s := orig_s; copy_s.set_x (99)
            create orig_c; orig_c.set_x (1); copy_c := orig_c; copy_c.set_x (99)
            Result := [orig_s.x, orig_c.x]
        end
end
