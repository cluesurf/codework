public class EmptyStatements {
    static int sumNonZero(int[] items) {
        int total = 0;
        for (int item : items) {
            if (item == 0)
                ;
            else
                total += item;
        }
        return total;
    }

    public static void main(String[] args) {
        System.out.println(sumNonZero(new int[] {0, 4, 0, 6}));
        System.out.println(sumNonZero(new int[] {0, 0}));
    }
}
