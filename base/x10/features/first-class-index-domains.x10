import x10.regionarray.Array;
import x10.regionarray.Region;

public class FirstClassIndexDomains {
    public static def main(args: Rail[String]) {
        val grid = Region.makeRectangular(1..3, 1..3);
        val a = new Array[Long](grid, 1);
        val b = new Array[Long](grid, 2);

        assert grid.size() == 9;
        assert a.region.equals(grid) && b.region.equals(grid);

        // X10 regions are immutable first-class index sets; intersect to derive a smaller grid.
        val resized = grid && Region.makeRectangular(1..2, 1..2);
        val aSmall = new Array[Long](resized, (pt: Point(2)) => a(pt));
        val bSmall = new Array[Long](resized, (pt: Point(2)) => b(pt));
        Console.OUT.println("grid=" + grid.size() + " resized=" + resized.size()
            + " aSmall=" + aSmall.size + " bSmall=" + bSmall.size);
    }
}
