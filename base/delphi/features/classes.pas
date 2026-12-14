program ClassesDemo;

{$APPTYPE CONSOLE}

type
  TBankAccount = class
  private
    FOwner: string;
    FBalance: Integer;
  public
    constructor Create(const AOwner: string; InitialBalance: Integer);
    function Deposit(Amount: Integer): Integer;
    property Owner: string read FOwner;
    property Balance: Integer read FBalance;
  end;

constructor TBankAccount.Create(const AOwner: string; InitialBalance: Integer);
begin
  FOwner := AOwner;
  FBalance := InitialBalance;
end;

function TBankAccount.Deposit(Amount: Integer): Integer;
begin
  Inc(FBalance, Amount);
  Result := FBalance;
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
