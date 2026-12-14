# Dockerfile

Dockerfile is a layered instruction language for assembling OCI container filesystem images. Each instruction extends a parent image or stage and can be cached independently by BuildKit.

## Implementation notes

- Container build recipes live in `code.dockerfile` and are checked offline by `test.sh` without requiring external registry pulls.
- Multi-environment parameterization uses `ARG` defaults combined with named `dev` and `prod` build targets (`FROM base AS dev` and `FROM base AS prod`).
- Policy validation encodes build-time invariant checks inside a dedicated `policy-check` stage before switching to a non-root `USER`.
- The 3-stage dependency DAG uses BuildKit multi-stage targets (`compile`, `test`, and `package`) linked by explicit `COPY --from=` edges.

## Trade-offs

- Named multi-stage targets make build dependencies explicit and cacheable with minimal tooling overhead.
- Lack of static typing or structured data types pushes complex policy logic into shell commands inside `RUN` steps or external linters.
