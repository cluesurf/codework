{{- define "app.sumAll" -}}
  {{- $total := 0 -}}
  {{- range . -}}
    {{- $total = add $total . -}}
  {{- end -}}
  {{- $total -}}
{{- end -}}
{{- $args := list 1 2 3 4 -}}
sum: {{ include "app.sumAll" $args }}
