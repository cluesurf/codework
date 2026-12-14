class Threads {
    static int sumSlice(int[] values) {
        int total = 0;
        for (int value : values) { total += value; }
        return total;
    }

    public static void main(String[] args) throws InterruptedException {
        int[] partials = new int[2];
        Thread left = new Thread(() -> partials[0] = sumSlice(new int[] { 1, 2, 3 }));
        Thread right = new Thread(() -> partials[1] = sumSlice(new int[] { 4, 5, 6 }));
        left.start();
        right.start();
        left.join();
        right.join();
        //@ assert partials[0] + partials[1] == 21;
        System.out.println(partials[0] + partials[1]);
    }
}
