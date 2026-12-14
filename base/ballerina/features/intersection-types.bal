import ballerina/io;

type Named record {
    string name;
};

type Aged record {
    int age;
};

type Person Named & Aged;

function badge(Person person) returns string {
    return string `${person.name} (${person.age})`;
}

public function main() {
    Person ada = {name: "Ada", age: 36};
    // badge({name: "Ada"}); // Compile error: missing required field 'age'
    io:println(badge(ada));
}
