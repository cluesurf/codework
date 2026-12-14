import ballerina/io;

type Person record {| int id; string name; int departmentId; |};
type Department record {| int id; string name; |};

public function main() {
    Person[] people = [
        {id: 1, name: "Ada", departmentId: 10},
        {id: 2, name: "Ben", departmentId: 20},
        {id: 3, name: "Cam", departmentId: 10}
    ];
    Department[] departments = [
        {id: 10, name: "Eng"},
        {id: 20, name: "Ops"}
    ];
    [string, string][] pairs = from Person p in people
        join Department d in departments
        on p.departmentId equals d.id
        order by p.id ascending
        select [p.name, d.name];
    io:println(pairs);
}
