class FrameConditions {
    static final class Point {
        /*@ spec_public @*/ int x;
        Point(int x) { this.x = x; }
    }

    /*@ public normal_behavior
      @   requires p != null;
      @   assignable p.x;
      @   ensures p.x == value;
      @*/
    static void setX(Point p, int value) {
        p.x = value;
    }

    public static void main(String[] args) {
        Point p = new Point(1);
        Point q = new Point(5);
        setX(p, 9);
        //@ assert p != q && p.x == 9 && q.x == 5;
        System.out.println(p.x + " " + q.x);
    }
}
