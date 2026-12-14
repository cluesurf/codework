{{- $greeting := "Hello, \"world\"\n" -}}
length: {{ len $greeting }}
endsWithNewline: {{ hasSuffix "\n" $greeting }}
message: {{ $greeting | quote }}
