public class Test {
    public static void main(String[] args) {
        if (args.length < 1) {
            System.err.println("Usage: java Test <max_depth>");
            System.exit(1);
        }

        int requestedDepth = Integer.parseInt(args[0]);
        System.out.println(Code.runTrees(requestedDepth));
    }
}
