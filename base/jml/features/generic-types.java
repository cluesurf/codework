import java.util.List;

class GenericTypes {
    /*@ public normal_behavior
      @   requires items != null;
      @   ensures items.isEmpty() ==> \result == fallback;
      @   pure
      @*/
    static <T> T firstOrDefault(List<T> items, T fallback) {
        return items.isEmpty() ? fallback : items.get(0);
    }

    public static void main(String[] args) {
        System.out.println(firstOrDefault(List.of(10, 20), 0));
        System.out.println(firstOrDefault(List.<String>of(), "none"));
    }
}
