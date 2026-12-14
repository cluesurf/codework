public class SetLiteralDemo {
    public static Integer uniqueTagCount() {
        Set<String> tags = new Set<String>{ 'red', 'blue', 'red', 'green' };
        return tags.size();
    }
}
