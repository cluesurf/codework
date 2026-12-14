public class TemperatureTier {
    public static String classify(Integer temp) {
        final String tier = temp >= 30 ? 'hot' : (temp >= 15 ? 'mild' : 'cold');
        return tier;
    }
}
