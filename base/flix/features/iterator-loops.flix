def totalChars(words: List[String]): Int32 =
    region rc {
        let sum = Ref.fresh(rc, 0);
        foreach (word <- words) {
            Ref.put(Ref.get(sum) + String.length(word), sum)
        };
        Ref.get(sum)
    }

def main(): Unit \ IO =
    println(totalChars(List#{"ant", "bear", "cat"}));
    println(totalChars(Nil))
