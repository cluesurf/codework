{{- $total := 10 -}}
{{- $innerTotal := 0 -}}
{{- if true -}}
  {{- $total := 25 -}}
  {{- $innerTotal = $total -}}
{{- end -}}
innerTotal: {{ $innerTotal }}
outerTotal: {{ $total }}
