import ballerina/io;
import ballerina/jballerina.java;

function newArrayList() returns handle = @java:Constructor {
    'class: "java.util.ArrayList"
} external;

function addElement(handle receiver, handle value) returns boolean = @java:Method {
    name: "add",
    'class: "java.util.ArrayList"
} external;

function listSize(handle receiver) returns int = @java:Method {
    name: "size",
    'class: "java.util.ArrayList"
} external;

public function main() {
    handle list = newArrayList();
    _ = addElement(list, java:fromString("alpha"));
    _ = addElement(list, java:fromString("beta"));
    io:println(listSize(list));
}
