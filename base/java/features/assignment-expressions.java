public class AssignmentExpressions {
    static int countLongWords(String[] words) {
        int count = 0;
        int length;
        for (String word : words) {
            if ((length = word.length()) > 3) {
                count++;
            }
        }
        return count;
    }

    public static void main(String[] args) {
        System.out.println(countLongWords(new String[] {"cat", "apple", "dog", "banana"}));
        System.out.println(countLongWords(new String[] {"a", "to", "be"}));
    }
}
