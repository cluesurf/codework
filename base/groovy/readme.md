# Groovy

Groovy implementations of the eight `codework` core benchmarks using `@CompileStatic` on hot loops and JVM standard library primitives (`java.net.http.HttpClient`, `java.util.concurrent`, `java.nio.file`) with zero external dependencies.

## Running locally

Verify all eight benchmarks with the repository harness:

```bash
node task/run.ts --language groovy
```
