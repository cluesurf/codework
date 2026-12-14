class WordLengthSum extends Object;

function int SumWordLengths() {
    local array<string> Words;
    local string Word;
    local int Total;
    Words.AddItem("ant");
    Words.AddItem("bear");
    Words.AddItem("cat");
    foreach Words(Word) {
        Total += Len(Word);
    }
    return Total;
}
