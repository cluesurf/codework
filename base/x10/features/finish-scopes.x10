public class FinishScopes {
    public static def runTransitiveFinish(): Long {
        val slots = new Rail[Long](2);
        finish {
            async {
                slots(0) = 10;
                async {
                    slots(1) = 20;
                }
            }
        }
        return slots(0) + slots(1);
    }

    public static def main(args: Rail[String]) {
        Console.OUT.println(runTransitiveFinish());
    }
}
