import x10.util.Pair;

public class SoftwareTransactionalMemory {
    public static def atomicTransfer(initialSavings: Long, initialChecking: Long, amount: Long): Pair[Long, Long] {
        val savings = new Cell[Long](initialSavings);
        val checking = new Cell[Long](initialChecking);
        val observedTotal = new Cell[Long](0);

        finish {
            async atomic {
                savings() -= amount;
                checking() += amount;
            }
            async atomic {
                observedTotal() = savings() + checking();
            }
        }
        assert observedTotal() == initialSavings + initialChecking;
        return Pair[Long, Long](savings(), checking());
    }

    public static def main(args: Rail[String]) {
        val balances = atomicTransfer(100, 50, 30);
        Console.OUT.println("(" + balances.first + ", " + balances.second + ")");
    }
}
