// Dense IEEE-754 double i-k-j matrix multiplication in Salesforce Apex
public with sharing class CodeworkMatrixMultiplication {
    public class MatrixData {
        public Integer size;
        public List<Double> leftValues;
        public List<Double> rightValues;

        public MatrixData(Integer size, List<Double> leftValues, List<Double> rightValues) {
            this.size = size;
            this.leftValues = leftValues;
            this.rightValues = rightValues;
        }
    }

    private static String formatFixed6(Double value) {
        Double clean = Math.abs(value) < 1e-12 ? 0.0 : value;
        String text = Decimal.valueOf(clean).setScale(6, RoundingMode.HALF_UP).toPlainString();
        return text == '-0.000000' ? '0.000000' : text;
    }

    public static MatrixData parseMatrices(String content) {
        List<String> tokens = content.trim().split('\\s+');
        Integer size = Integer.valueOf(tokens[0]);
        Integer total = size * size;
        List<Double> leftValues = new List<Double>();
        List<Double> rightValues = new List<Double>();
        for (Integer i = 0; i < total; i++) {
            leftValues.add(Double.valueOf(tokens[1 + i]));
        }
        for (Integer i = 0; i < total; i++) {
            rightValues.add(Double.valueOf(tokens[1 + total + i]));
        }
        return new MatrixData(size, leftValues, rightValues);
    }

    public static List<String> multiplyMatrices(MatrixData data) {
        Integer size = data.size;
        Integer total = size * size;
        List<Double> product = new List<Double>();
        for (Integer i = 0; i < total; i++) {
            product.add(0.0);
        }

        for (Integer row = 0; row < size; row++) {
            Integer rowOffset = row * size;
            for (Integer pivot = 0; pivot < size; pivot++) {
                Double factor = data.leftValues[rowOffset + pivot];
                Integer pivotOffset = pivot * size;
                for (Integer col = 0; col < size; col++) {
                    product[rowOffset + col] = product[rowOffset + col] + factor * data.rightValues[pivotOffset + col];
                }
            }
        }

        Double trace = 0.0;
        Double totalSum = 0.0;
        for (Integer i = 0; i < size; i++) {
            trace += product[i * size + i];
        }
        for (Integer i = 0; i < total; i++) {
            totalSum += product[i];
        }

        Integer mid = size / 2;
        return new List<String>{
            'size ' + size,
            'trace ' + formatFixed6(trace),
            'sum ' + formatFixed6(totalSum),
            'corners ' + formatFixed6(product[0]) + ' ' +
                formatFixed6(product[mid * size + mid]) + ' ' +
                formatFixed6(product[total - 1])
        };
    }
}
