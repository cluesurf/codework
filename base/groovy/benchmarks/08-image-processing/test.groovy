import java.nio.file.Files
import java.nio.file.Paths

@groovy.transform.SourceURI
URI sourceUri

if (args.length < 4) {
    System.err.println "Usage: test.groovy <input_ppm> <output_pgm> <out_width> <out_height> [workers]"
    System.exit(1)
}

def code = new GroovyShell().parse(new File(new File(sourceUri).parentFile, 'code.groovy'))
int outW = Integer.parseInt(args[2])
int outH = Integer.parseInt(args[3])
byte[] raw = Files.readAllBytes(Paths.get(args[0]))
def out = code.processImage(raw, outW, outH)
Files.write(Paths.get(args[1]), (byte[]) out.pgmBytes)

println String.format(
    Locale.ROOT,
    "dimensions %dx%d min %d max %d mean %.4f sum %d",
    outW,
    outH,
    out.minByte,
    out.maxByte,
    out.mean,
    out.pixelSum
)
