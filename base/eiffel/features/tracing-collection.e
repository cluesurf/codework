class GC_DEMO
inherit
    MEMORY
feature
    run_collection: BOOLEAN
        local
            head, middle, tail, orphan_a, orphan_b: LINKABLE [INTEGER]
        do
            create head.put (1); create middle.put (2); create tail.put (3)
            head.put_right (middle); middle.put_right (tail)
            create orphan_a.put (10); create orphan_b.put (20)
            orphan_a.put_right (orphan_b); orphan_b.put_right (orphan_a)
            orphan_a := Void; orphan_b := Void
            full_collect
            Result := head.right = middle and middle.right = tail
        end
end
