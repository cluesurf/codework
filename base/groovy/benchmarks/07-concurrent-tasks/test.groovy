import java.nio.charset.StandardCharsets
import java.nio.file.Files
import java.nio.file.Paths

@groovy.transform.SourceURI
URI sourceUri

if (args.length < 3) {
    System.err.println "Usage: test.groovy <base_url> <jobs_file> <concurrency>"
    System.exit(1)
}

def code = new GroovyShell().parse(new File(new File(sourceUri).parentFile, 'code.groovy'))
List<String> rawLines = Files.readAllLines(Paths.get(args[1]), StandardCharsets.UTF_8)
print code.runConcurrentTasks(args[0], rawLines, Math.max(1, Integer.parseInt(args[2])))
