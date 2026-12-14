import ballerina/io;

type Order record {|
    readonly int id;
    string customer;
    int amount;
|};

public function main() {
    table<Order> key(id) orders = table [
        {id: 1, customer: "Ada", amount: 40},
        {id: 2, customer: "Maya", amount: 75},
        {id: 3, customer: "Maya", amount: 25}
    ];
    Order? primary = orders[2];
    Order[] byCustomer = from Order row in orders
        where row.customer == "Maya"
        order by row.id ascending
        select row;
    io:println(primary);
    io:println(byCustomer);
}
