import ballerina/io;
import ballerina/lang.regexp;

function formatFixed6(float value) returns string {
    float normalized = value == 0.0 ? 0.0 : value;
    boolean negative = normalized < 0.0;
    float absoluteValue = negative ? -normalized : normalized;
    int scaled = <int>float:round(absoluteValue * 1000000.0);
    int wholePart = scaled / 1000000;
    int fractionalPart = scaled % 1000000;
    string fractionalText = fractionalPart.toString().padZero(6);
    string sign = (negative && scaled > 0) ? "-" : "";
    return string `${sign}${wholePart}.${fractionalText}`;
}

public function main(string... arguments) returns error? {
    if arguments.length() < 1 {
        return error("missing input file");
    }
    string text = check io:fileReadString(arguments[0]);
    string[] tokens = re `\s+`.split(text.trim());
    int size = check int:fromString(tokens[0]);
    int cellCount = size * size;
    float[] left = [];
    float[] right = [];
    int index = 0;
    while index < cellCount {
        left.push(check float:fromString(tokens[1 + index]));
        right.push(check float:fromString(tokens[1 + cellCount + index]));
        index += 1;
    }
    MatrixSummary summary = multiplyMatrices(size, left, right);
    io:println(string `size ${summary.size}`);
    io:println(string `trace ${formatFixed6(summary.trace)}`);
    io:println(string `sum ${formatFixed6(summary.total)}`);
    io:println(string `corners ${formatFixed6(summary.firstCorner)} ${formatFixed6(summary.middleCorner)} ${formatFixed6(summary.lastCorner)}`);
}
