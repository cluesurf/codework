secret_counter := class:
    var Count<private> : int = 0

    Next<public>() : int =
        set Count += 1
        Count

RunSecretCounter() : tuple(int, int) =
    Counter := secret_counter{}
    First := Counter.Next()
    Second := Counter.Next()
    # Direct external access to Counter.Count fails at compile time.
    (First, Second)
