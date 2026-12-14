import ballerina/io;

type SalaryEntry record {|
    string department;
    int amount;
|};

public function main() {
    SalaryEntry[] salaries = [
        {department: "Eng", amount: 100},
        {department: "Eng", amount: 140},
        {department: "Ops", amount: 90},
        {department: "Ops", amount: 110}
    ];
    [string, int, int][] highSpend = from var {department, amount} in salaries
        group by department
        let int headcount = count(amount), int totalSalary = sum(amount)
        where totalSalary > 200
        select [department, headcount, totalSalary];
    io:println(highSpend);
}
