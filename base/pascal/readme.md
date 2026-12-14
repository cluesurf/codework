# Pascal

Pascal is a strongly typed, structured systems and application language compiled ahead of time to native machine code by Free Pascal (`fpc`).

## Overview

- **Typing**: Static, strong structural and nominal typing with `ObjFPC` mode (`{$mode objfpc}{$H+}`)
- **Execution**: Native ahead-of-time compilation via Free Pascal (`fpc -O3`)
- **Memory**: Manual pointer/heap management (`New`/`Dispose`), deterministic value records, and reference-counted `AnsiString` / dynamic arrays
- **Concurrency**: Native OS threads via `cthreads` and `TThread`
- **Toolchain**: Free Pascal Compiler (`fpc -iV`, `fpc -O3`)
