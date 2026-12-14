import ballerina/io;

// Generate browsable HTML API docs for the package with: bal doc

# Adds sales tax to a base price using exact decimal arithmetic.
#
# + price - Base price before tax
# + rate - Fractional tax rate such as `0.08d`
# + return - Total price including tax
public function addTax(decimal price, decimal rate) returns decimal {
    return price + (price * rate);
}

public function main() {
    io:println(addTax(100.00d, 0.08d));
}
