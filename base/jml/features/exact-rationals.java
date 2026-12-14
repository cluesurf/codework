class ExactRationals {
    static final class Rational {
        /*@ spec_public @*/ final long numerator;
        /*@ spec_public @*/ final long denominator;

        //@ public invariant denominator > 0;

        //@ requires denominator != 0;
        Rational(long numerator, long denominator) {
            long divisor = gcd(Math.abs(numerator), Math.abs(denominator));
            long sign = denominator < 0 ? -1 : 1;
            this.numerator = sign * numerator / divisor;
            this.denominator = Math.abs(denominator) / divisor;
        }

        static long gcd(long a, long b) { return b == 0 ? a : gcd(b, a % b); }
        Rational add(Rational other) {
            return new Rational(numerator * other.denominator + other.numerator * denominator, denominator * other.denominator);
        }
        Rational multiply(Rational other) {
            return new Rational(numerator * other.numerator, denominator * other.denominator);
        }
        @Override public String toString() { return numerator + "/" + denominator; }
    }

    public static void main(String[] args) {
        Rational sum = new Rational(1, 3).add(new Rational(1, 6));
        Rational product = new Rational(2, 3).multiply(new Rational(9, 4));
        //@ assert sum.numerator == 1 && sum.denominator == 2;
        //@ assert product.numerator == 3 && product.denominator == 2;
        System.out.println(sum + " " + product);
    }
}
