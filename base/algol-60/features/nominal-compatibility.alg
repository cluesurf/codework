begin
  comment ALGOL 60 enforces distinct static types integer, real, Boolean ;
  integer procedure closeAccount(accountId);
    value accountId; integer accountId;
    closeAccount := accountId;

  integer account;
  Boolean customerFlag;
  account := 1;
  customerFlag := true;
  outinteger(1, closeAccount(account))
end
