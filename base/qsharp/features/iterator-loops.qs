namespace Example {
    function WordChars(word : String) : Int {
        if word == "ant" or word == "cat" {
            return 3;
        } elif word == "bear" {
            return 4;
        } else {
            return 0;
        }
    }

    function TotalChars(words : String[]) : Int {
        mutable total = 0;
        for word in words {
            set total += WordChars(word);
        }
        return total;
    }

    @EntryPoint()
    function Main() : (Int, Int) {
        return (TotalChars(["ant", "bear", "cat"]), TotalChars([]));
    }
}
