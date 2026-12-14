import static java.lang.Math.max;
import static java.lang.Math.min;

class SelectiveImports {
    //@ ensures \result == 3;
    //@ pure
    static int lowest() {
        return min(3, 7);
    }

    //@ ensures \result == 7;
    //@ pure
    static int highest() {
        return max(3, 7);
    }

    public static void main(String[] args) {
        // abs(-3); // compile error: abs was not imported
        System.out.println(lowest() + " " + highest());
    }
}
