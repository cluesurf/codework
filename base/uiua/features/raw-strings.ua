# A $ raw string keeps backslashes verbatim without escape processing.
RawPath ← $ C:\users\ada\notes.txt
EscapedPath ← "C:\\users\\ada\\notes.txt"

⍤ "raw path should match escaped path" ≍ EscapedPath RawPath
&p RawPath
