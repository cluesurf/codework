import ballerina/io;

enum TrafficLight {
    Red,
    Yellow,
    Green
}

function nextLight(TrafficLight light) returns TrafficLight {
    match light {
        Red => { return Green; }
        Green => { return Yellow; }
        Yellow => { return Red; }
    }
}

public function main() {
    io:println(nextLight(Red));
    io:println(nextLight(Green));
    io:println(nextLight(Yellow));
}
