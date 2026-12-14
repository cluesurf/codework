# Calor

Calor (Coding Agent Language for Optimized Reasoning) is a C#-implemented language distributed as a .NET global tool and MSBuild SDK that compiles `.calr` source to C#. Public signatures declare parameter refinements (`int:x | (# >= 0)`), `=>` postconditions checked over a fixed-width bit-vector subset in Z3, and `!` effect rows, backed by a 19-tool MCP server and C# migration tooling.

## Implementation notes

- Upstream public repository: [juanmicrosoft/calor](https://github.com/juanmicrosoft/calor).
- `01-hello-world` uses Calor v0.30 indentation syntax with a pure `Greeting` function in `code.calr` and a `cw` console-write entry stub in `test.calr`.
- This is an emerging 2026 catalog entry authored from public documentation and awaits live toolchain execution and maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Emitting standard C# lets verified modules join existing .NET builds with runtime guards preserving contracts outside Z3's modeled subset.
- The v0.30 syntax rewrite broke compatibility with v0.29 files, and project evaluations note that authoring new Calor still requires extra iterations compared to C#.
