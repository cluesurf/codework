class LIST_UTILS [G]
feature
    first_or_default (items: LIST [G]; fallback: G): G
        do
            if not items.is_empty then
                Result := items.first
            else
                Result := fallback
            end
        end
end
