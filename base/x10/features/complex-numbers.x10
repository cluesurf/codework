import x10.lang.Complex;

public class ComplexNumbers {
    public static def main(args: Rail[String]) {
        val first = Complex(3.0, 4.0);
        val second = Complex(1.0, -2.0);

        val sum = first + second;
        val product = first * second;
        val magnitude = first.abs();

        Console.OUT.println("sum=" + sum + " product=" + product + " abs=" + magnitude);
    }
}
