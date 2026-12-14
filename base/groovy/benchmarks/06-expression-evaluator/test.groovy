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
List<String> rawLines = Files.readAllLines(Paths.get(args[0]), StandardCharsets.UTF_8)
print code.evaluateLines(rawLines)
