// Java supports built-in implicit widening (int -> double) and autoboxing (int -> Integer).
public class ImplicitConversions {
    static String walkDistance(double meters) {
        return (long) meters + "m";
    }

    static String walkDistanceBoxed(Number meters) {
        return meters.intValue() + "m";
    }

    public static void main(String[] args) {
        System.out.println(walkDistance(5));
        System.out.println(walkDistanceBoxed(12));
    }
}
