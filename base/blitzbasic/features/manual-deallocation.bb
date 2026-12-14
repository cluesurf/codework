Local bank% = CreateBank(16)
PokeInt bank%, 0, 5
PokeInt bank%, 4, 10
PokeInt bank%, 8, 15
PokeInt bank%, 12, 20

Local total% = 0
For i% = 0 To 3
    total% = total% + PeekInt(bank%, i% * 4)
Next
FreeBank bank%
bank% = 0
Print total% ; 50
