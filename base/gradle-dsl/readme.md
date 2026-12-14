# Gradle DSL

Gradle DSL uses type-safe Kotlin scripts (`.gradle.kts`) or Groovy scripts to configure lazy task dependency graphs, incremental input and output tracking, and JVM or Android build lifecycles.

## Implementation notes

- Authored in Gradle Kotlin DSL (`code.gradle.kts` and `test.gradle.kts`) and executed via `gradle --no-daemon -q -b {source} verify`.
- Because `apply(from = "code.gradle.kts")` compiles each script in an isolated classloader, `code.gradle.kts` exports configuration builders, validators, and task graphs through standard `project.extra` maps, typed lambdas, and registered Gradle tasks.
- Multi-environment manifests layer base defaults, `dev` and `prod` presets, and caller overrides with deep `healthcheck` merging.
- The 3-stage build DAG registers real Gradle `compile`, `test`, and `package` tasks with explicit `dependsOn`, `inputs`, and `outputs` declarations.

## Trade-offs

- Static Kotlin typing and incremental task input/output caching give strong IDE support and reliable rebuild avoidance.
- Cold JVM script compilation and daemon startup add noticeable latency for small standalone configuration checks.
