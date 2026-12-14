public class SafeBuffer {
    public static Integer sumAndAppend(List<Integer> values) {
        Integer total = 0;
        for (Integer v : values) {
            total += v;
        }
        // Managed runtime enforces bounds and object lifetimes with no raw pointers
        values.add(total);
        return total;
    }
}
