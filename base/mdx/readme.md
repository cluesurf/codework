# MDX

MDX combines Markdown prose with embedded JavaScript expressions and JSX components. It compiles into an ECMAScript module that exports a component function executable with any JSX runtime.

## Implementation notes

- `01-structured-document` mixes Markdown headings and fenced code and math blocks with an exported `SummaryTable` JSX component that formats right-aligned numeric columns and relies on JSX text escaping for `<`, `>`, and `&`.
- `02-component-or-theme` defines a single reusable `StatusBadge` and `BenchmarkRunList` component in MDX and renders both populated and empty benchmark lists without duplicating markup.
- `test.mjs` compiles each `.mdx` file using `@mdx-js/mdx` and verifies that the generated module contains valid component output, escaped characters, and conditional rendering branches.

## Trade-offs

- Authoring documentation alongside live reusable JSX components eliminates duplication between prose and UI demos.
- Strict JSX parsing rules inside Markdown require escaping literal `<` and `{` characters outside code blocks and tie compilation to a JavaScript toolchain.
