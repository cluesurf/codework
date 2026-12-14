{{- $counter := dict "value" 10 -}}
{{- with $counter -}}
  {{- $_ := set . "value" (add .value 5) -}}
  {{- $_ := set . "value" (add .value 3) -}}
finalValue: {{ .value }}
{{- end -}}
