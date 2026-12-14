class ITERATOR_LOOP_DEMO
feature
    total_length: INTEGER
        local
            words: ARRAY [STRING]
        do
            words := <<"ant", "bear", "cat">>
            across words as w loop
                Result := Result + w.item.count
            end
        end
end
