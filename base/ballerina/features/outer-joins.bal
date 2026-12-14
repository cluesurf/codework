import ballerina/io;

type Department record {| int id; string name; |};
type Person record {| int id; string name; int departmentId; |};

public function main() {
    Department[] departments = [
        {id: 10, name: "Eng"},
        {id: 20, name: "Ops"},
        {id: 30, name: "Legal"}
    ];
    Person[] people = [
        {id: 1, name: "Ada", departmentId: 10},
        {id: 2, name: "Ben", departmentId: 20}
    ];
    [string, string?][] roster = from Department d in departments
        outer join Person p in people
        on d.id equals p?.departmentId
        select [d.name, p?.name];
    io:println(roster);
}
