# Match consecutive duplicated words using capture group 1 and \1
s/.*\<\([a-z][a-z]*\)[[:space:]][[:space:]]*\1\>.*/\1/
