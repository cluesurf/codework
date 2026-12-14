{$mode objfpc}{$H+}
program ClassesDemo;

type
  TBankAccount = class
  public
    Owner: string;
    Balance: Integer;
    constructor Create(const AccountOwner: string; InitialBalance: Integer);
    function Deposit(Amount: Integer): Integer;
  end;

constructor TBankAccount.Create(const AccountOwner: string; InitialBalance: Integer);
begin
  Owner := AccountOwner;
  Balance := InitialBalance;
end;

function TBankAccount.Deposit(Amount: Integer): Integer;
begin
  Inc(Balance, Amount);
  Result := Balance;
end;

var
  Alice, Bob: TBankAccount;
begin
  Alice := TBankAccount.Create('Alice', 100);
  Bob := TBankAccount.Create('Bob', 20);
  try
    WriteLn(Alice.Deposit(50));
    WriteLn(Bob.Balance);
  finally
    Alice.Free;
    Bob.Free;
  end;
end.
