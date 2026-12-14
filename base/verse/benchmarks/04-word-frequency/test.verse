using { /UnrealEngine.com/Temporary/Diagnostics }

RunWordFrequency() : void =
    Summary := CountWords("Alpha beta alpha gamma, Beta! alpha delta123gamma", 10)
    for (Entry : Summary.Entries):
        Print("{Entry.Word} {Entry.Count}")
    Print("total {Summary.TotalWords} unique {Summary.UniqueWords}")
