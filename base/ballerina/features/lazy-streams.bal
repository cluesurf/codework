import ballerina/io;

class NaturalGenerator {
    private int current = 0;

    public isolated function next() returns record {| int value; |}? {
        self.current += 1;
        return {value: self.current};
    }
}

function firstEvenNaturals(int count) returns int[] {
    stream<int> naturals = new (new NaturalGenerator());
    return from int n in naturals
        where n % 2 == 0
        limit count
        select n;
}

public function main() {
    io:println(firstEvenNaturals(4));
}
