namespace InvariantsDemo;

type
  Account = public class
  private
    fBalance: Integer;
  public
    property Balance: Integer read fBalance;
    constructor(initial: Integer); require initial >= 0; begin fBalance := initial; end;
    method Deposit(n: Integer); require n >= 0; begin fBalance := fBalance + n; end;
    method Withdraw(n: Integer); require (n >= 0) and (n <= fBalance); begin fBalance := fBalance - n; end;
  invariants
    fBalance >= 0;
  end;

end.
