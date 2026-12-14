import x10.regionarray.Dist;
import x10.regionarray.DistArray;
import x10.regionarray.Region;

public class DistributedDomains {
    public static def main(args: Rail[String]) {
        val region = Region.makeRectangular(1..16);
        val domain = Dist.makeBlock(region);
        val values = DistArray.make[Long](domain);

        finish for (p in domain.places()) at (p) async {
            for (pt in domain | here) {
                assert domain(pt) == here;
                values(pt) = pt(0) * 2;
            }
        }

        for (i in 1..4) {
            val v = at (domain(i)) values(i);
            Console.OUT.println("A(" + i + ") = " + v);
        }
    }
}
