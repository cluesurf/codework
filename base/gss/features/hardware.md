# GSS Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Uniform and varying values

- Feature slug: `uniform-and-varying-values`
- Support: built in
- Reference: https://ispc.github.io/ispc.html

Distinguish gang shared values from per-instance values.

## Shader pipeline stages

- Feature slug: `shader-pipeline-stages`
- Support: built in
- Reference: https://www.gss-lang.dev/docs

Declare vertex fragment compute mesh or ray-generation entry points in shader code.

## Texture and sampler builtins

- Feature slug: `texture-and-sampler-builtins`
- Support: built in
- Reference: https://www.gss-lang.dev/docs

Sample filtered mipmapped images directly through dedicated shader hardware types.

## Inline assembly

- Feature slug: `inline-assembly`
- Support: unsupported
- Reference: https://www.gss-lang.dev/docs

Embed target instructions with explicit inputs and outputs.
