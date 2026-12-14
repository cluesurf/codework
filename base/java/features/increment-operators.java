public class IncrementOperators {
    public static void main(String[] args) {
        int counter = 5;
        int before = counter++;
        int after = ++counter;
        System.out.println("before=" + before + " after=" + after + " counter=" + counter);
    }
}
