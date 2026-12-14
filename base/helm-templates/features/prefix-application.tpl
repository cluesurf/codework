{{- define "app.computeScaled" -}}
  {{- mul (add .a .b) .c -}}
{{- end -}}
scaled: {{ include "app.computeScaled" (dict "a" 3 "b" 4 "c" 5) }}
