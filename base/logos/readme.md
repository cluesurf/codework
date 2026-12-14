# Logos

Write readable command-line automation scripts with string interpolation, pipeline transforms, explicit Result error values, and optional standalone binary compilation or Go embedding. Built in Go with sandboxable embedding, table literals, |> pipe chains, try-propagated {ok, value, error} results, lightweight spawn concurrency, and lgs build single-binary packaging.

## Implementation notes

- Upstream public repository: [codetesla51/logos](https://github.com/codetesla51/logos).
- Logos is implemented in Go (`lgs`), supporting REPL execution, formatting (`lgs fmt`), standalone packaging (`lgs build`), and sandboxed Go embedding.
- It provides `table{...}` maps, `|>` pipelines, string interpolation, `spawn` concurrency, and `{ok, value, error}` results with `try`.
- This is an initial catalog manifest authored from public upstream documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Go embedding with explicit file, network, and shell sandbox flags makes Logos easy to drop into CLI and server apps.
- Dynamic tree-walking execution favors scripting ergonomics over static typing and raw numeric speed.
