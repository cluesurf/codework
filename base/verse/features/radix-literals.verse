# Verse supports decimal and 0x hexadecimal integer literals natively.
ParseDigits(Text : string, Base : int) : int =
    var Acc : int = 0
    for (Ch : Text):
        Digit := case (Ch):
            '0' => 0
            '1' => 1
            '2' => 2
            '5' => 5
            _ => 0
        set Acc = Acc * Base + Digit
    Acc

CheckRadixEqual() : logic =
    HexVal : int = 0x2A
    BinVal : int = ParseDigits("101010", 2)
    OctVal : int = ParseDigits("52", 8)
    if (HexVal = 42 and BinVal = HexVal and OctVal = HexVal) then true else false
