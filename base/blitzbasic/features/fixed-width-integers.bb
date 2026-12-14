; Fixed-width integer storage via BlitzBasic memory banks
Local smallBank% = CreateBank(1) : PokeByte smallBank%, 0, 127
Local portBank% = CreateBank(2)  : PokeShort portBank%, 0, 65535
Local wideBank% = CreateBank(8)  : PokeInt wideBank%, 0, $D4A51000 : PokeInt wideBank%, 4, 232
Print "Int8 bytes=" + Str$(BankSize(smallBank%)) + " val=" + Str$(PeekByte(smallBank%, 0))
Print "UInt16 bytes=" + Str$(BankSize(portBank%)) + " val=" + Str$(PeekShort(portBank%, 0))
Print "Int64 bytes=" + Str$(BankSize(wideBank%))
FreeBank smallBank% : FreeBank portBank% : FreeBank wideBank%
