// Generate HTML API documentation with valadoc:
// valadoc -o docs built-in-documentation-generator.vala

/**
 * Computes the total price after applying a tax rate.
 *
 * @param price The base price before tax.
 * @param rate The fractional tax rate (for example 0.08 for 8%).
 * @return The price including tax.
 */
public double add_tax (double price, double rate) {
    return price * (1.0 + rate);
}

void main () {
    print ("%.2f\n", add_tax (100.0, 0.08));
}
