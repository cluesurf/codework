program NominalCompatibility;

{$APPTYPE CONSOLE}

uses
  System.SysUtils;

type
  TAccount = record
    Id: Integer;
  end;

  TCustomer = record
    Id: Integer;
  end;

function CloseAccount(const Account: TAccount): string;
begin
  Result := 'closed-' + IntToStr(Account.Id);
end;

var
  Account: TAccount;
  Customer: TCustomer;
begin
  Account.Id := 1;
  Customer.Id := 1;
  WriteLn(CloseAccount(Account));
  // CloseAccount(Customer); // Compile error: Incompatible types 'TAccount' and 'TCustomer'
end.
