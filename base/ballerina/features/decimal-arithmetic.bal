import ballerina/io;

public function main() {
    decimal tenth = 0.1d;
    decimal fifth = 0.2d;
    decimal third = 0.3d;
    boolean exactEqual = (tenth + fifth) == third;
    decimal invoiceTotal = 19.99d * 3d;
    io:println(exactEqual);
    io:println(invoiceTotal);
}
