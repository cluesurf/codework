import ballerina/io;

function channelRoundTrip() returns int {
    worker producer {
        21 -> consumer;
    }
    worker consumer returns int {
        int value = <- producer;
        return value * 2;
    }
    return wait consumer;
}

public function main() {
    io:println(channelRoundTrip());
}
