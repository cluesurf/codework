public class CallByValue {
    public static def addTenLocally(var amount: Long): Long {
        amount = amount + 10;
        return amount;
    }

    public static def main(args: Rail[String]) {
        val price = 50;
        val updated = addTenLocally(price);
        Console.OUT.println("returned=" + updated + " price=" + price);
    }
}
