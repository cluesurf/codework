{{- define "app.classifySign" -}}
  {{- if gt . 0 -}}
positive
  {{- else if lt . 0 -}}
negative
  {{- else -}}
zero
  {{- end -}}
{{- end -}}
result: {{ include "app.classifySign" -7 | trim }}
