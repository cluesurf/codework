{{- define "app.parsePositive" -}}
  {{- $n := atoi . -}}
  {{- if le $n 0 -}}
    {{- fail (printf "expected positive integer, got %s" .) -}}
  {{- end -}}
  {{- $n -}}
{{- end -}}
{{- $raw := "12" -}}
{{- $fallback := ternary (include "app.parsePositive" $raw) "0" (gt (atoi $raw) 0) -}}
parsed: {{ $fallback }}
