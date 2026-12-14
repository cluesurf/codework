/* Classes encapsulate per-instance state and methods behind a shared blueprint */
CLASS BankAccount:
    DEFINE PUBLIC PROPERTY Owner   AS CHARACTER NO-UNDO GET. PRIVATE SET.
    DEFINE PUBLIC PROPERTY Balance AS DECIMAL   NO-UNDO GET. PRIVATE SET.

    CONSTRUCTOR PUBLIC BankAccount (INPUT ownerName AS CHARACTER, INPUT initialBalance AS DECIMAL):
        Owner   = ownerName.
        Balance = initialBalance.
    END CONSTRUCTOR.

    METHOD PUBLIC DECIMAL Deposit (INPUT amount AS DECIMAL):
        Balance = Balance + amount.
        RETURN Balance.
    END METHOD.
END CLASS.

DEFINE VARIABLE alice AS BankAccount NO-UNDO.
DEFINE VARIABLE bob   AS BankAccount NO-UNDO.
alice = NEW BankAccount("Alice", 100).
bob   = NEW BankAccount("Bob", 20).
PUT UNFORMATTED STRING(alice:Deposit(50)) " " STRING(bob:Balance) SKIP. /* 150 20 */
