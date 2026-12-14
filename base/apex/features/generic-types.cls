public class GenericCollectionDemo {
    // Apex parameterizes built-in List<T>, Set<T>, and Map<K, V> collections
    public static Object firstOrDefault(List<Object> items, Object fallback) {
        return items.isEmpty() ? fallback : items[0];
    }

    public static List<Object> sample() {
        List<Integer> nums = new List<Integer>{ 10, 20 };
        List<String> empty = new List<String>();
        return new List<Object>{
            firstOrDefault(new List<Object>(nums), 0),
            firstOrDefault(new List<Object>(empty), 'none')
        };
    }
}
