class CALL_BY_VALUE_DEMO
feature
    add_ten_locally (amount: INTEGER): INTEGER
        local
            copy_amount: INTEGER
        do
            copy_amount := amount + 10
            Result := copy_amount
        end

    check_caller: TUPLE [returned: INTEGER; caller_price: INTEGER]
        local
            price, updated: INTEGER
        do
            price := 50
            updated := add_ten_locally (price)
            Result := [updated, price]
        end
end
