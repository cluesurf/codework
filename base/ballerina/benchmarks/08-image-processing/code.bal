public type ImageSummary record {|
    byte[] pgmBytes;
    int minimumPixel;
    int maximumPixel;
    float meanPixel;
    int pixelSum;
|};

function clampIndex(int value, int maximum) returns int {
    if value < 0 {
        return 0;
    }
    if value > maximum {
        return maximum;
    }
    return value;
}

public function processPpmImage(byte[] inputBytes, int outWidth, int outHeight) returns ImageSummary|error {
    int length = inputBytes.length();
    int offset = 0;
    string[] headerTokens = [];

    while headerTokens.length() < 4 && offset < length {
        int current = <int>inputBytes[offset];
        if current == 35 {
            while offset < length && <int>inputBytes[offset] != 10 {
                offset += 1;
            }
            offset += 1;
        } else if current == 32 || current == 9 || current == 10 || current == 13 {
            offset += 1;
        } else {
            byte[] tokenBytes = [];
            while offset < length {
                int ch = <int>inputBytes[offset];
                if ch == 32 || ch == 9 || ch == 10 || ch == 13 || ch == 35 {
                    break;
                }
                tokenBytes.push(inputBytes[offset]);
                offset += 1;
            }
            headerTokens.push(check string:fromBytes(tokenBytes));
        }
    }

    if offset < length && (<int>inputBytes[offset] == 32 || <int>inputBytes[offset] == 9 || <int>inputBytes[offset] == 10 || <int>inputBytes[offset] == 13) {
        offset += 1;
    }

    int inWidth = check int:fromString(headerTokens[1]);
    int inHeight = check int:fromString(headerTokens[2]);
    float[] gray = [];
    gray.setLength(inWidth * inHeight);

    int pixelIndex = 0;
    while pixelIndex < inWidth * inHeight {
        float red = <float>(<int>inputBytes[offset + pixelIndex * 3]);
        float green = <float>(<int>inputBytes[offset + pixelIndex * 3 + 1]);
        float blue = <float>(<int>inputBytes[offset + pixelIndex * 3 + 2]);
        gray[pixelIndex] = 0.299 * red + 0.587 * green + 0.114 * blue;
        pixelIndex += 1;
    }

    float[] resized = [];
    resized.setLength(outWidth * outHeight);
    int dy = 0;
    while dy < outHeight {
        float sy = outHeight > 1 ? (<float>dy) * (<float>(inHeight - 1)) / (<float>(outHeight - 1)) : 0.0;
        int y0 = <int>float:floor(sy);
        int y1 = clampIndex(y0 + 1, inHeight - 1);
        float fy = sy - (<float>y0);
        int dx = 0;
        while dx < outWidth {
            float sx = outWidth > 1 ? (<float>dx) * (<float>(inWidth - 1)) / (<float>(outWidth - 1)) : 0.0;
            int x0 = <int>float:floor(sx);
            int x1 = clampIndex(x0 + 1, inWidth - 1);
            float fx = sx - (<float>x0);
            float top = gray[y0 * inWidth + x0] * (1.0 - fx) + gray[y0 * inWidth + x1] * fx;
            float bottom = gray[y1 * inWidth + x0] * (1.0 - fx) + gray[y1 * inWidth + x1] * fx;
            resized[dy * outWidth + dx] = top * (1.0 - fy) + bottom * fy;
            dx += 1;
        }
        dy += 1;
    }

    float[] weights = [1.0, 4.0, 6.0, 4.0, 1.0];
    float[] blurred = [];
    blurred.setLength(outWidth * outHeight);
    int row = 0;
    while row < outHeight {
        int column = 0;
        while column < outWidth {
            float total = 0.0;
            int ky = -2;
            while ky <= 2 {
                int sy = clampIndex(row + ky, outHeight - 1);
                float wy = weights[ky + 2];
                int kx = -2;
                while kx <= 2 {
                    int sx = clampIndex(column + kx, outWidth - 1);
                    total += resized[sy * outWidth + sx] * wy * weights[kx + 2];
                    kx += 1;
                }
                ky += 1;
            }
            blurred[row * outWidth + column] = total / 256.0;
            column += 1;
        }
        row += 1;
    }

    float[] magnitude = [];
    magnitude.setLength(outWidth * outHeight);
    float minMag = 1e30;
    float maxMag = -1e30;
    row = 0;
    while row < outHeight {
        int yUp = clampIndex(row - 1, outHeight - 1);
        int yDown = clampIndex(row + 1, outHeight - 1);
        int column = 0;
        while column < outWidth {
            int xLeft = clampIndex(column - 1, outWidth - 1);
            int xRight = clampIndex(column + 1, outWidth - 1);
            float gx = -blurred[yUp * outWidth + xLeft] + blurred[yUp * outWidth + xRight]
                - 2.0 * blurred[row * outWidth + xLeft] + 2.0 * blurred[row * outWidth + xRight]
                - blurred[yDown * outWidth + xLeft] + blurred[yDown * outWidth + xRight];
            float gy = -blurred[yUp * outWidth + xLeft] - 2.0 * blurred[yUp * outWidth + column] - blurred[yUp * outWidth + xRight]
                + blurred[yDown * outWidth + xLeft] + 2.0 * blurred[yDown * outWidth + column] + blurred[yDown * outWidth + xRight];
            float mag = float:sqrt(gx * gx + gy * gy);
            magnitude[row * outWidth + column] = mag;
            if mag < minMag { minMag = mag; }
            if mag > maxMag { maxMag = mag; }
            column += 1;
        }
        row += 1;
    }

    string header = string `P5${"\n"}${outWidth} ${outHeight}${"\n"}255${"\n"}`;
    byte[] outputBytes = header.toBytes().clone();
    int minPixel = 255;
    int maxPixel = 0;
    int pixelSum = 0;
    float span = maxMag - minMag;
    foreach float mag in magnitude {
        int pixel = 0;
        if span >= 1e-12 {
            pixel = clampIndex(<int>float:floor((mag - minMag) * 255.0 / span + 0.5), 255);
        }
        outputBytes.push(<byte>pixel);
        if pixel < minPixel { minPixel = pixel; }
        if pixel > maxPixel { maxPixel = pixel; }
        pixelSum += pixel;
    }

    return {
        pgmBytes: outputBytes,
        minimumPixel: minPixel,
        maximumPixel: maxPixel,
        meanPixel: (<float>pixelSum) / (<float>(outWidth * outHeight)),
        pixelSum: pixelSum
    };
}
