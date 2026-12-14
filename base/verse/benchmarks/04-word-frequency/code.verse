word_entry := struct:
    Word : string = ""
    Count : int = 0

word_summary := struct:
    Entries : []word_entry = array{}
    TotalWords : int = 0
    UniqueWords : int = 0

ToLowerAscii(Letter : char)<decides><transacts> : char =
    LowerMap := map{
        'A' => 'a', 'B' => 'b', 'C' => 'c', 'D' => 'd', 'E' => 'e', 'F' => 'f',
        'G' => 'g', 'H' => 'h', 'I' => 'i', 'J' => 'j', 'K' => 'k', 'L' => 'l',
        'M' => 'm', 'N' => 'n', 'O' => 'o', 'P' => 'p', 'Q' => 'q', 'R' => 'r',
        'S' => 's', 'T' => 't', 'U' => 'u', 'V' => 'v', 'W' => 'w', 'X' => 'x',
        'Y' => 'y', 'Z' => 'z',
        'a' => 'a', 'b' => 'b', 'c' => 'c', 'd' => 'd', 'e' => 'e', 'f' => 'f',
        'g' => 'g', 'h' => 'h', 'i' => 'i', 'j' => 'j', 'k' => 'k', 'l' => 'l',
        'm' => 'm', 'n' => 'n', 'o' => 'o', 'p' => 'p', 'q' => 'q', 'r' => 'r',
        's' => 's', 't' => 't', 'u' => 'u', 'v' => 'v', 'w' => 'w', 'x' => 'x',
        'y' => 'y', 'z' => 'z'
    }
    LowerMap[Letter]

CountWords(Text : string, TopCount : int) : word_summary =
    var Counts : [string]int = map{}
    var Current : string = ""
    var TotalWords : int = 0

    for (Character : Text):
        if (Lowered := ToLowerAscii[Character]):
            set Current += "{Lowered}"
        else if (Current.Length > 0):
            Existing := Counts[Current] or 0
            if (set Counts[Current] = Existing + 1) {}
            set TotalWords += 1
            set Current = ""

    if (Current.Length > 0):
        Existing := Counts[Current] or 0
        if (set Counts[Current] = Existing + 1) {}
        set TotalWords += 1

    var Entries : []word_entry = for (Word -> Count : Counts):
        word_entry{Word := Word, Count := Count}

    var Outer : int = 1
    loop:
        if (Outer >= Entries.Length):
            break
        if (Key := Entries[Outer]):
            var Inner : int = Outer
            loop:
                if (Inner <= 0):
                    break
                if (Previous := Entries[Inner - 1]):
                    if (Previous.Count < Key.Count):
                        if (set Entries[Inner] = Previous) {}
                        set Inner -= 1
                    else:
                        break
                else:
                    break
            if (set Entries[Inner] = Key) {}
        set Outer += 1

    UniqueWords := Entries.Length
    Limit := if (TopCount < UniqueWords) then TopCount else UniqueWords
    TopEntries := for (Index := 0..Limit - 1, Entry := Entries[Index]): Entry
    word_summary{Entries := TopEntries, TotalWords := TotalWords, UniqueWords := UniqueWords}
