import ballerina/io;

type Labeled record {
    string label;
};

type Product record {|
    string label;
    int price;
|};

function printLabel(Labeled item) returns string {
    return string `Label is ${item.label}`;
}

public function main() {
    Product tea = {label: "Tea", price: 5};
    io:println(printLabel(tea));
}
