public class WordLengthSum {
    public static Integer totalLength() {
        List<String> words = new List<String>{ 'ant', 'bear', 'cat' };
        Integer total = 0;
        for (String word : words) {
            total += word.length();
        }
        return total;
    }
}
