struct Account
    id::Int
end

struct Customer
    id::Int
end

close_account(account::Account)::String = "closed-$(account.id)"

println(close_account(Account(1)))

try
    close_account(Customer(1))
catch error
    println("Customer rejected -> ", typeof(error))
end
