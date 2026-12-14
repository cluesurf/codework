class ACCOUNT
create make
feature
    id: INTEGER
    make (an_id: INTEGER) do id := an_id end
end

class CUSTOMER
create make
feature
    id: INTEGER
    make (an_id: INTEGER) do id := an_id end
end

class LEDGER
feature
    close_account (account: ACCOUNT): INTEGER
        do
            Result := account.id
        end
end
