{{- $items := list 3 -1 4 -2 5 -}}
{{- $sum := 0 -}}
{{- range $n := $items -}}
  {{- if lt $n 0 -}}
    {{- continue -}}
  {{- end -}}
  {{- $sum = add $sum $n -}}
{{- end -}}
sum: {{ $sum }}
