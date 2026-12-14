# Extended raw-string delimiters `r##'...'##` preserve quotes and inner
# hash characters verbatim without any backslash escapes.
let quoted = r##'she said "it's #ok#"'##

print $quoted
print ($quoted | str length)
