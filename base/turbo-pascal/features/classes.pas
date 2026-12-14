program ClassesDemo;
type
  TBankAccount = object
    Owner: string[32];
    Balance: LongInt;
    function Deposit(amount: LongInt): LongInt;
  end;

function TBankAccount.Deposit(amount: LongInt): LongInt;
begin
  Balance := Balance + amount;
  Deposit := Balance;
end;

var
  first, second: TBankAccount;
begin
  first.Owner := 'Ada'; first.Balance := 100;
  second.Owner := 'Lin'; second.Balance := 100;
  WriteLn(first.Deposit(50), ' ', second.Balance); { 150 100 }
end.
