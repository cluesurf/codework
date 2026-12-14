# Consecutive $ lines embed multi-line JSON verbatim without escaping quotes or backslashes.
Snippet ← $ {
          $   "path": "C:\bin\app"
          $ }

Contains ← |2.1 /↥ ⌕

HasPath ← Contains "C:\\bin\\app" Snippet
HasKey ← Contains "\"path\"" Snippet
⍤ "expected verbatim Windows path" HasPath
⍤ "expected verbatim quoted key" HasKey
&p [HasPath HasKey]
