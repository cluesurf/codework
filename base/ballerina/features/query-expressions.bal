import ballerina/io;

type Employee record {|
    string name;
    string department;
    int salary;
|};

public function main() {
    Employee[] employees = [
        {name: "Ada", department: "Eng", salary: 140},
        {name: "Ben", department: "Ops", salary: 95},
        {name: "Cam", department: "Eng", salary: 110}
    ];
    string[] engNames = from Employee e in employees
        where e.department == "Eng"
        order by e.salary descending
        select e.name;
    io:println(engNames);
}
