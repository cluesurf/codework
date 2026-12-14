import ballerina/io;

function runTwoStepFiber() returns string[] {
    worker stepper {
        "step1" -> function;
        "step2" -> function;
    }
    string first = <- stepper;
    string second = <- stepper;
    return [first, second];
}

public function main() {
    io:println(runTwoStepFiber());
}
