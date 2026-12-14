unit Accounts {
  export public type Account = Account { id : Int };
  export public type Customer = Customer { id : Int };

  export public close_account : Account -> Int =
    lambda account.
      match account {
        Account { id } => id
      };

  -- Accepted: Account { id = 1 }; Customer { id = 1 } is rejected statically.
  export public closed_id : Int =
    close_account (Account { id = 1 });
}
