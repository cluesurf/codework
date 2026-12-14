public class ZeroInitializationByDefault {
    static class Metrics {
        int count;
        double ratio;
        boolean active;
        String label;
    }

    public static void main(String[] args) {
        Metrics metrics = new Metrics();
        System.out.println(metrics.count + " " + metrics.ratio + " " + metrics.active + " " + metrics.label);
    }
}
