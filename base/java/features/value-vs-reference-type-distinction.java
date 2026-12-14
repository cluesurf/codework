public class ValueVsReferenceTypeDistinction {
    static class PointClass {
        int x;
        PointClass(int x) { this.x = x; }
    }

    public static void main(String[] args) {
        int originalPrimitive = 1;
        int copyPrimitive = originalPrimitive;
        copyPrimitive = 99;

        PointClass originalObject = new PointClass(1);
        PointClass copyObject = originalObject;
        copyObject.x = 99;

        System.out.println(originalPrimitive + " " + copyPrimitive);
        System.out.println(originalObject.x + " " + copyObject.x);
    }
}
