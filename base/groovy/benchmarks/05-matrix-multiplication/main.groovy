import groovy.transform.CompileStatic
import java.nio.charset.StandardCharsets
import java.nio.file.Files
import java.nio.file.Paths

@CompileStatic
void runMatrixMultiplication(String filePath) {
    String content = Files.readString(Paths.get(filePath), StandardCharsets.UTF_8)
    StringTokenizer tokenizer = new StringTokenizer(content)
    int n = Integer.parseInt(tokenizer.nextToken())
    int count = n * n

    double[] a = new double[count]
    double[] b = new double[count]
    for (int i = 0; i < count; i++) {
        a[i] = Double.parseDouble(tokenizer.nextToken())
    }
    for (int i = 0; i < count; i++) {
        b[i] = Double.parseDouble(tokenizer.nextToken())
    }

    double[] c = new double[count]
    for (int i = 0; i < n; i++) {
        int iRow = i * n
        for (int k = 0; k < n; k++) {
            double aik = a[iRow + k]
            if (aik == 0.0d) {
                continue
            }
            int kRow = k * n
            for (int j = 0; j < n; j++) {
                c[iRow + j] += aik * b[kRow + j]
            }
        }
    }

    double trace = 0.0d
    for (int i = 0; i < n; i++) {
        trace += c[i * n + i]
    }
    double total = 0.0d
    for (int i = 0; i < count; i++) {
        total += c[i]
    }

    int mid = n >> 1
    StringBuilder sb = new StringBuilder()
    sb.append('size ').append(n).append('\n')
    sb.append(String.format(Locale.ROOT, 'trace %.6f%n', trace))
    sb.append(String.format(Locale.ROOT, 'sum %.6f%n', total))
    sb.append(String.format(Locale.ROOT, 'corners %.6f %.6f %.6f%n', c[0], c[mid * n + mid], c[count - 1]))
    print sb.toString()
}

if (args.length < 1) {
    System.err.println "Usage: main.groovy <input_file>"
    System.exit(1)
}

runMatrixMultiplication(args[0])
