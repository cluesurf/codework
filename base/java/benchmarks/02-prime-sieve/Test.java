public class Test {
    public static void main(String[] args) {
        if (args.length < 1) {
            System.err.println("Usage: java Test <limit>");
            System.exit(1);
        }

        int limit = Integer.parseInt(args[0]);
        Code.SieveResult res = Code.sieve(limit);
        System.out.println(res.count() + " " + res.lastPrime() + " " + res.sum());
    }
}
