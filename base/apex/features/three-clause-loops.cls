public class PowerSum {
    public static Integer sumPowersBelowHundred() {
        Integer total = 0;
        for (Integer x = 1; x < 100; x *= 2) {
            total += x;
        }
        return total;
    }
}
