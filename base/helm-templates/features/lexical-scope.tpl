{{- define "app.addBase" -}}
  {{- $base := 10 -}}
  {{- add . $base -}}
{{- end -}}
{{- $base := 100 -}}
callerBase: {{ $base }}
result: {{ include "app.addBase" 5 }}
