class BANK_ACCOUNT
create
    make
feature
    owner: STRING
    balance: INTEGER

    make (an_owner: STRING; initial_balance: INTEGER)
        do
            owner := an_owner
            balance := initial_balance
        end

    deposit (amount: INTEGER): INTEGER
        do
            balance := balance + amount
            Result := balance
        end
end
