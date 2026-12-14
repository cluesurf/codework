MODULE NominalCompatibility;

  TYPE
    Account* = RECORD id*: INTEGER END;
    Customer* = RECORD id*: INTEGER END;

  PROCEDURE CloseAccount* (IN account: Account): INTEGER;
  BEGIN
    RETURN account.id
  END CloseAccount;

  PROCEDURE Demo* (): INTEGER;
    VAR acc: Account;
  BEGIN
    acc.id := 1;
    (* Passing Customer to CloseAccount is rejected at compile time *)
    RETURN CloseAccount(acc)
  END Demo;

END NominalCompatibility.
