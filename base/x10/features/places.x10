public class Places {
    public static def computeAtPlace(): Long {
        val origin = Place.FIRST_PLACE;
        val localResults = new Rail[Long](1);
        val remote = Place.numPlaces() > 1 ? origin.next() : origin;
        val computed = at (remote) {
            val product = 7 * 6;
            product
        };
        localResults(0) = computed;
        return localResults(0);
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(computeAtPlace());
    }
}
