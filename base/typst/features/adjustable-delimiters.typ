// Four-backtick extended delimiters embed quotes, hashes, and fences verbatim.
#let quoted = ````
she said "it's #ok#"
````.text

#assert.eq(quoted, "she said \"it's #ok#\"")
#assert.eq(quoted.len(), 20)
