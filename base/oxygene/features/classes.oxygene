namespace ClassesDemo;

type
  BankAccount = public class
  public
    property Owner: String;
    property Balance: Integer;
    constructor(aOwner: String; aBalance: Integer); begin Owner := aOwner; Balance := aBalance; end;
    method Deposit(amount: Integer): Integer;
    begin
      Balance := Balance + amount;
      exit Balance;
    end;
  end;

method Run: tuple of (Integer, Integer);
begin
  var ada := new BankAccount('Ada', 100);
  var ben := new BankAccount('Ben', 100);
  ada.Deposit(50);
  exit (ada.Balance, ben.Balance);
end;

end.
