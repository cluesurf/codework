public class Test {
    public static void main(String[] args) {
        int limit = args.length >= 1 ? Integer.parseInt(args[0]) : 1000000;
        Code.SieveResult res = Code.sieve(limit);
        System.out.println(res.count() + " " + res.lastPrime() + " " + res.sum());
    }
}
