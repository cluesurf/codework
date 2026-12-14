public class ClampUtil {
    public static Integer clamp(Integer value, Integer low, Integer high) {
        if (value < low) {
            return low;
        } else if (value > high) {
            return high;
        } else {
            return value;
        }
    }
}
