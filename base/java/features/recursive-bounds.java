public class RecursiveBounds {
    record Version(int major, int minor) implements Comparable<Version> {
        public int compareTo(Version other) {
            int cmp = Integer.compare(major, other.major);
            return cmp != 0 ? cmp : Integer.compare(minor, other.minor);
        }
    }

    static <T extends Comparable<T>> T maximum(T first, T second) {
        return first.compareTo(second) >= 0 ? first : second;
    }

    public static void main(String[] args) {
        System.out.println(maximum(new Version(1, 9), new Version(2, 1)));
        System.out.println(maximum(new Version(3, 0), new Version(3, 0)));
    }
}
