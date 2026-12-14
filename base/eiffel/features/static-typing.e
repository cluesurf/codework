class STATIC_TYPING_DEMO
feature
    line_total (unit_price, quantity: INTEGER): INTEGER
        do
            Result := unit_price * quantity
        end

    demo: INTEGER
        do
            Result := line_total (15, 3)
        end
end
