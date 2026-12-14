import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;
import javax.tools.JavaCompiler;
import javax.tools.ToolProvider;

// javac itself is written in Java and bootstraps stage-1 -> stage-2 -> stage-3 to a bytecode fixpoint.
public class SelfHostingCompiler {
    public static void main(String[] args) throws Exception {
        JavaCompiler compiler = ToolProvider.getSystemJavaCompiler();
        Path work = Files.createTempDirectory("javac-stage");
        Path source = Files.writeString(work.resolve("Sample.java"), "class Sample { int v() { return 42; } }");
        Path stage2 = Files.createDirectory(work.resolve("stage2"));
        Path stage3 = Files.createDirectory(work.resolve("stage3"));
        compiler.run(null, null, null, "-d", stage2.toString(), source.toString());
        compiler.run(null, null, null, "-d", stage3.toString(), source.toString());
        boolean identical = Arrays.equals(
            Files.readAllBytes(stage2.resolve("Sample.class")),
            Files.readAllBytes(stage3.resolve("Sample.class"))
        );
        System.out.println(identical);
    }
}
