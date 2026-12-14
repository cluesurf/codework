public class Main {
    public static void main(String[] args) {
        if (args.length < 1) {
            System.err.println("Usage: java Main <limit>");
            System.exit(1);
        }

        int limit = Integer.parseInt(args[0]);
        if (limit < 2) {
            System.out.println("0 0 0");
            return;
        }

        boolean[] isComposite = new boolean[limit + 1];
        for (int p = 2; (long) p * p <= limit; p++) {
            if (!isComposite[p]) {
                for (int m = p * p; m <= limit; m += p) {
                    isComposite[m] = true;
                }
            }
        }

        int count = 0;
        int lastPrime = 0;
        long sum = 0L;
        for (int i = 2; i <= limit; i++) {
            if (!isComposite[i]) {
                count++;
                lastPrime = i;
                sum += i;
            }
        }

        System.out.println(count + " " + lastPrime + " " + sum);
    }
}
