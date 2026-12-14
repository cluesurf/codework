public class VariadicParameters {
    static int sumAll(int... values) {
        int total = 0;
        for (int value : values) {
            total += value;
        }
        return total;
    }

    public static void main(String[] args) {
        System.out.println(sumAll(1, 2, 3, 4) + " " + sumAll());
    }
}
