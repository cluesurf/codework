module {
  public type LedgerError = {
    #Unauthorized;
    #ZeroAmount;
    #InsufficientBalance;
  };

  public type LedgerResult<T> = {
    #ok : T;
    #err : LedgerError;
  };

  public class TokenLedger(ownerAccount : Text) {
    let owner : Text = ownerAccount;
    var totalSupply : Nat = 0;
    var entries : [(Text, Nat)] = [];

    public func getTotalSupply() : Nat {
      totalSupply
    };

    public func balanceOf(account : Text) : Nat {
      var index = 0;
      while (index < entries.size()) {
        let (key, value) = entries[index];
        if (key == account) {
          return value;
        };
        index += 1;
      };
      0
    };

    func setBalance(account : Text, nextBalance : Nat) {
      var found = false;
      let updated = Array.tabulate<(Text, Nat)>(entries.size(), func(index) {
        let (key, value) = entries[index];
        if (key == account) {
          found := true;
          (key, nextBalance)
        } else {
          (key, value)
        }
      });
      if (found) {
        entries := updated;
      } else {
        let grown = Array.tabulate<(Text, Nat)>(entries.size() + 1, func(index) {
          if (index < entries.size()) {
            entries[index]
          } else {
            (account, nextBalance)
          }
        });
        entries := grown;
      };
    };

    public func mint(caller : Text, recipient : Text, amount : Nat) : LedgerResult<Nat> {
      if (caller != owner) {
        return #err(#Unauthorized);
      };
      if (amount == 0) {
        return #err(#ZeroAmount);
      };
      let nextBalance = balanceOf(recipient) + amount;
      setBalance(recipient, nextBalance);
      totalSupply += amount;
      #ok(nextBalance)
    };

    public func transfer(sender : Text, recipient : Text, amount : Nat) : LedgerResult<Bool> {
      if (amount == 0) {
        return #err(#ZeroAmount);
      };
      let senderBalance = balanceOf(sender);
      if (senderBalance < amount) {
        return #err(#InsufficientBalance);
      };
      setBalance(sender, senderBalance - amount : Nat);
      setBalance(recipient, balanceOf(recipient) + amount);
      #ok(true)
    };
  };
};
