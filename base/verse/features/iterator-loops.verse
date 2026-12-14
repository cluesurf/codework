TotalChars(Words : []string) : int =
    var Total : int = 0
    for (Word : Words):
        set Total += Word.Length
    Total

RunIteratorLoops() : tuple(int, int) =
    (TotalChars(array{"ant", "bear", "cat"}), TotalChars(array{}))
