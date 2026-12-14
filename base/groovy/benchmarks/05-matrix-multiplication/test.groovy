import java.nio.charset.StandardCharsets
import java.nio.file.Files
import java.nio.file.Paths

@groovy.transform.SourceURI
URI sourceUri

if (args.length < 1) {
    System.err.println "Usage: test.groovy <input_file>"
    System.exit(1)
}

def code = new GroovyShell().parse(new File(new File(sourceUri).parentFile, 'code.groovy'))
String content = Files.readString(Paths.get(args[0]), StandardCharsets.UTF_8)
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

double[] c = code.multiply(n, a, b)
print code.summarize(n, c)
