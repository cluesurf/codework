import ballerina/io;

function formatEvalFloat(float value) returns string {
    boolean negative = value < 0.0;
    float absoluteValue = negative ? -value : value;
    int scaled = <int>float:round(absoluteValue * 1000000.0);
    int wholePart = scaled / 1000000;
    int fractionalPart = scaled % 1000000;
    string sign = (negative && scaled > 0) ? "-" : "";
    return string `${sign}${wholePart}.${fractionalPart.toString().padZero(6)}`;
}

public function main(string... arguments) returns error? {
    if arguments.length() < 1 {
        return error("missing input file");
    }
    string[] lines = check io:fileReadLines(arguments[0]);
    foreach string rawLine in lines {
        string trimmed = rawLine.trim();
        if trimmed.length() == 0 || trimmed.startsWith("#") {
            continue;
        }
        float|error outcome = evaluateLine(trimmed);
        if outcome is float {
            io:println(string `ok ${formatEvalFloat(outcome)}`);
        } else {
            io:println(string `error ${outcome.message()}`);
        }
    }
}
