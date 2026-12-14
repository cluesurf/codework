import ballerina/io;

function computePipeline() returns int {
    worker workerA {
        21 -> workerB;
    }
    worker workerB returns int {
        int incoming = <- workerA;
        return incoming * 2;
    }
    return wait workerB;
}

public function main() {
    io:println(computePipeline());
}
