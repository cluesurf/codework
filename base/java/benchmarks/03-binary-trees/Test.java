public class Test {
    public static void main(String[] args) {
        int requestedDepth = args.length >= 1 ? Integer.parseInt(args[0]) : 14;
        System.out.println(Code.runTrees(requestedDepth));
    }
}
