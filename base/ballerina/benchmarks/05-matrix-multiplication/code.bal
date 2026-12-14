public type MatrixSummary record {|
    int size;
    float trace;
    float total;
    float firstCorner;
    float middleCorner;
    float lastCorner;
|};

public function multiplyMatrices(int size, float[] left, float[] right) returns MatrixSummary {
    float[] product = [];
    product.setLength(size * size);

    int row = 0;
    while row < size {
        int rowOffset = row * size;
        int inner = 0;
        while inner < size {
            float leftValue = left[rowOffset + inner];
            int innerOffset = inner * size;
            int column = 0;
            while column < size {
                product[rowOffset + column] = product[rowOffset + column] + leftValue * right[innerOffset + column];
                column += 1;
            }
            inner += 1;
        }
        row += 1;
    }

    float trace = 0.0;
    float total = 0.0;
    int index = 0;
    while index < size {
        trace += product[index * size + index];
        index += 1;
    }
    foreach float value in product {
        total += value;
    }

    int middle = size / 2;
    return {
        size: size,
        trace: trace,
        total: total,
        firstCorner: product[0],
        middleCorner: product[middle * size + middle],
        lastCorner: product[size * size - 1]
    };
}
