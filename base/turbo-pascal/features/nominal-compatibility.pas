program NominalCompatibility;
type
  TAccount = record
    Id: Integer;
  end;
  TCustomer = record
    Id: Integer;
  end;

procedure CloseAccount(account: TAccount);
begin
  WriteLn('Closed account ', account.Id);
end;

var
  acc: TAccount;
begin
  acc.Id := 1;
  CloseAccount(acc); { TCustomer is rejected at compile time }
end.
