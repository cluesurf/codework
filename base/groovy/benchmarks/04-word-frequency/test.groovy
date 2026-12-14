import java.nio.file.Files
import java.nio.file.Paths

@groovy.transform.SourceURI
URI sourceUri

if (args.length < 1) {
    System.err.println "Usage: test.groovy <input_file> [top_n]"
    System.exit(1)
}

def code = new GroovyShell().parse(new File(new File(sourceUri).parentFile, 'code.groovy'))
byte[] raw = Files.readAllBytes(Paths.get(args[0]))
int topN = args.length > 1 ? Math.max(0, Integer.parseInt(args[1])) : 10
println code.wordFrequency(raw, topN)
