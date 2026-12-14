public class DataClassesAndDerivedRecords {
    record Point(int x, int y) {
        Point withY(int nextY) {
            return new Point(x, nextY);
        }
    }

    public static void main(String[] args) {
        Point p1 = new Point(3, 4);
        Point p2 = new Point(3, 4);
        System.out.println(p1.equals(p2) + " " + p1.withY(9));
    }
}
