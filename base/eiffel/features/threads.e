class SUM_WORKER
inherit THREAD
create make_with_items
feature
    items: ARRAY [INTEGER]
    partial_sum: INTEGER
    make_with_items (a_items: ARRAY [INTEGER]) do make; items := a_items end
    execute do across items as x loop partial_sum := partial_sum + x.item end end
end

class PARALLEL_SUM
feature
    total: INTEGER
        local
            w1, w2: SUM_WORKER
        do
            create w1.make_with_items (<<1, 2, 3>>)
            create w2.make_with_items (<<4, 5, 6>>)
            w1.launch; w2.launch; w1.join; w2.join
            Result := w1.partial_sum + w2.partial_sum
        end
end
