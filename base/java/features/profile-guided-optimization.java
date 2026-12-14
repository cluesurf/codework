// Step 1: native-image --pgo-instrument ProfileGuidedOptimization -o classify && ./classify
// Step 2: native-image --pgo ProfileGuidedOptimization -o classify && ./classify
public class ProfileGuidedOptimization {
    static String classify(int x) {
        return x < 99 ? "fast" : "slow";
    }

    public static void main(String[] args) {
        int fastHits = 0;
        for (int i = 0; i < 1000; i++) {
            if ("fast".equals(classify(i % 100))) fastHits++;
        }
        System.out.println(classify(1) + " (" + fastHits + ")");
    }
}
