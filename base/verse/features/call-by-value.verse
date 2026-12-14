AddTenLocally(Amount : int) : int =
    var LocalCopy : int = Amount
    set LocalCopy = LocalCopy + 10
    LocalCopy

RunCallByValue() : tuple(int, int) =
    var Price : int = 50
    Updated := AddTenLocally(Price)
    # Updated is 60 while caller's Price remains 50.
    (Updated, Price)
