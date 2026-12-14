{{- $words := list "ant" "bear" "cat" -}}
{{- $total := 0 -}}
{{- range $word := $words -}}
  {{- $total = add $total (len $word) -}}
{{- end -}}
totalLength: {{ $total }}
