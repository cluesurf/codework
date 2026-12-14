class ORDER_UTILS [G -> COMPARABLE]
feature
    largest (first, second: G): G
        do
            if first >= second then
                Result := first
            else
                Result := second
            end
        end
end
