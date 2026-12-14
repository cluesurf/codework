class PAIR_SUM
feature
    sum_pair (a, b: INTEGER): INTEGER
        local
            left, right: INTEGER
        do
            left := a + 1
            right := b + 1
            Result := left + right
        end
end
