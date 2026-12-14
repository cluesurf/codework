// X10 single-type imports bring only Min and Max from package stats into scope.
import stats.Min;
import stats.Max;

public class SelectiveImports {
    public static def main(args: Rail[String]) {
        Console.OUT.println(Min.of(3, 7));
        Console.OUT.println(Max.of(3, 7));
        // Abs.of(-3); // compile error: stats.Abs was not imported
    }
}
