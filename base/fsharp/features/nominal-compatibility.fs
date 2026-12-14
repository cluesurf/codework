type Account = { Id: int }
type Customer = { Id: int }

let closeAccount (account: Account) =
    $"closed-{account.Id}"

let account: Account = { Id = 1 }
let customer: Customer = { Id = 1 }

printfn "%s" (closeAccount account)
ignore customer
// closeAccount customer // compile error: expected Account, got Customer
