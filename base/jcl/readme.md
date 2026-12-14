# JCL

Job Control Language (JCL) is IBM's declarative batch orchestration language for z/OS JES2 and JES3 mainframe schedulers. It defines batch jobs, execution steps, physical dataset allocations (`DD`), symbolic procedure parameters (`PROC`/`PEND`), and return-code conditional execution (`IF`/`THEN`/`ELSE`/`ENDIF`) using 80-column slash-slash control statements.

## Domain scope and implementation notes

- JCL is a batch job scheduler and dataset-binding control language rather than an arithmetic or string-processing language. General-purpose algorithmic benchmarks (`02-prime-sieve`, `03-word-frequency`, `04-matrix-multiplication`) are therefore omitted in favor of three authentic mainframe batch tasks (`01-batch-job`, `02-dataset-allocation`, and `03-step-dag`).
- Each benchmark separates a reusable parameterized JCL procedure (`PROC` to `PEND`) in `code.jcl` from the executable `JOB` harness, symbolic overrides, instream `SYSIN` test records, and return-code checks in `test.jcl`.
- `buildCommand` assembles a self-contained z/OS submission deck (`{buildDirectory}/job.jcl`) by splicing the instream `PROC` immediately beneath the `JOB` card for submission through the Open Mainframe Project Zowe CLI (`zowe zos-jobs submit`).
- `01-batch-job` invokes `IEBGENER` to copy an instream greeting to `SYSOUT=*`.
- `02-dataset-allocation` allocates fixed-block sequential datasets (`RECFM=FB,LRECL=80,BLKSIZE=0`), executes `DFSORT` (`PGM=SORT`) with `INCLUDE COND` filtering and deterministic key sorting, and cleans up scratch datasets.
- `03-step-dag` models a deterministic 3-step `COMPILE` to `TEST` to `PACKAGE` dependency DAG passing temporary datasets (`&&OBJ`, `&&LOAD`) gated by `IF`/`THEN`/`ELSE` return-code expressions.

## Trade-offs

- Decoupling logical `DDNAME` references from physical disk and tape allocations lets compiled mainframe programs run across environments without recompilation.
- Column-sensitive card syntax, lack of general variables or loops, and strict coupling to z/OS JES spoolers prevent standalone POSIX execution outside a mainframe or Hercules emulator.
