# GSS

GSS (GPU Style Sheets) is a CSS-like domain-specific language for 3D scenes that compiles `@scene` declarations, selectors, cascades, transitions, and `@keyframes` into a single signed-distance raymarching shader for WebGPU and WebGL2. Scenes can embed directly into web pages through the `<gss-scene>` custom element, npm runtime, or Vite plugin without Three.js or polygon meshes.

## Implementation notes

- Upstream public repository: [LukyVj/GSS](https://github.com/LukyVj/GSS).
- Published on npm as `gss-lang` with an online playground and reference at [gss-lang.dev](https://www.gss-lang.dev) plus a VS Code extension (`lukyvj.gss-language`).
- The `01-hello-world` files stage the animated sphere scene from the upstream README for maintainer PR verification in `cluesurf/codework`.

## Trade-offs

- Familiar CSS syntax lowers the barrier to authoring animated 3D shaders and lets the compiler emit standalone WGSL and GLSL.
- Rendering is constrained to signed distance functions inside one compiled shader, and the upstream README notes that syntax may still change in early 0.0.x releases.
