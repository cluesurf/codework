class ACCOUNT
feature
    balance: INTEGER

    deposit (n: INTEGER)
        require
            non_negative: n >= 0
        do
            balance := balance + n
        end

    withdraw (n: INTEGER)
        require
            valid_amount: n >= 0 and n <= balance
        do
            balance := balance - n
        end
invariant
    non_negative_balance: balance >= 0
end
