import ballerina/io;

type JobPacket readonly & record {|
    int id;
|};

class UnsafeCursor {
    int position = 0;
}

isolated function readPacketId(JobPacket packet) returns int {
    return packet.id;
}

public function main() returns error? {
    JobPacket packet = {id: 7};
    future<int> task = start readPacketId(packet);
    io:println(check wait task);
    // UnsafeCursor cursor = new ();
    // Passing mutable non-isolated UnsafeCursor across isolated tasks is rejected at compile time.
}
