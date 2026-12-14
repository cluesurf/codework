-- CTL state formulas bind values immutably; state updates appear across EX/AX steps
base = 10
next = base + 5
AG (base = 10 && next = 15)
AG (counter = 0 -> EX (counter = 1 && EX (counter = 2)))
