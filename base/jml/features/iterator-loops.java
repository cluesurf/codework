import java.util.List;

class IteratorLoops {
    //@ requires words != null;
    //@ ensures \result >= 0;
    //@ pure
    static int totalCharacters(List<String> words) {
        int total = 0;
        //@ loop_invariant total >= 0;
        for (String word : words) {
            total += word.length();
        }
        return total;
    }

    public static void main(String[] args) {
        System.out.println(totalCharacters(List.of("ant", "bear", "cat")));
        System.out.println(totalCharacters(List.of()));
    }
}
