// Generate HTML API documentation directly with the compiler:
// dmd -D -Df=docs/tax.html built-in-documentation-generator.d
import std.stdio : writeln;

/// Computes the total price after applying sales tax.
///
/// Params:
///   price = Base item price before tax.
///   rate  = Fractional tax rate (for example 0.08 for 8%).
///
/// Returns: The price including tax.
public double addTax(double price, double rate) pure nothrow @nogc @safe {
    return price * (1.0 + rate);
}

void main() {
    writeln(addTax(100.0, 0.08));
}
