# MathML

MathML (Mathematical Markup Language) is a W3C XML vocabulary for representing mathematical notation and structure natively inside web browsers and publishing pipelines. Presentation MathML models identifiers (`<mi>`), numbers (`<mn>`), operators (`<mo>`), text (`<mtext>`), and aligned tables (`<mtable>`).

## Implementation notes

- `01-structured-document` uses Presentation MathML `<mtable>` with explicit `columnalign` attributes for left-aligned labels and right-aligned numeric values, XML entity escaping (`&lt;`, `&gt;`, `&amp;`) inside `<mo>` operators, and the asymptotic prime-sieve bound `T(n) = O(n log log n)`.
- `02-component-or-theme` expresses the conditional empty versus populated state mapping as a piecewise brace definition alongside the WCAG luminance contrast equation shared by light and dark design tokens.
- `test.sh` validates XML syntax and checks MathML namespace and structural counts with `xmllint`.

## Trade-offs

- Native browser rendering and assistive-technology speech generation work without shipping external JavaScript math engines.
- Writing raw MathML by hand is verbose compared to LaTeX or Typst math syntax, so authors typically generate it or reserve hand-editing for compact formulas.
