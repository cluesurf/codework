import ballerina/io;

function formatFixed4(float value) returns string {
    int scaled = <int>float:round(value * 10000.0);
    int wholePart = scaled / 10000;
    int fractionalPart = scaled % 10000;
    return string `${wholePart}.${fractionalPart.toString().padZero(4)}`;
}

public function main(string... arguments) returns error? {
    if arguments.length() < 4 {
        return error("usage: <input_ppm> <output_pgm> <out_width> <out_height> [workers]");
    }
    byte[] inputBytes = check io:fileReadBytes(arguments[0]);
    string outputPath = arguments[1];
    int outWidth = check int:fromString(arguments[2]);
    int outHeight = check int:fromString(arguments[3]);

    ImageSummary summary = check processPpmImage(inputBytes, outWidth, outHeight);
    check io:fileWriteBytes(outputPath, summary.pgmBytes);
    io:println(string `dimensions ${outWidth}x${outHeight} min ${summary.minimumPixel} max ${summary.maximumPixel} mean ${formatFixed4(summary.meanPixel)} sum ${summary.pixelSum}`);
}
