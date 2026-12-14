#import "Basic";

total_chars :: (words: [] string) -> int {
    total := 0;
    for word: words {
        total += word.count;
    }
    return total;
}

main :: () {
    words := string.["ant", "bear", "cat"];
    empty: [] string;
    print("% %\n", total_chars(words), total_chars(empty));
}
