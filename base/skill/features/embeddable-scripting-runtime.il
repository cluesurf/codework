; Embedded SKILL evaluation entry point invoked by the Cadence host
procedure(evalEmbeddedSnippet(snippet)
  evalstring(snippet)
)

; Host EDA C runtime evaluates the snippet in an isolated SKILL frame
printf("result=%d\n" evalEmbeddedSnippet("6 * 7"))
