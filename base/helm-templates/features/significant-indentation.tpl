{{- define "app.classifySign" -}}
  {{- if gt . 0 -}}positive{{- else if lt . 0 -}}negative{{- else -}}zero{{- end -}}
{{- end -}}
apiVersion: v1
kind: ConfigMap
metadata:
  name: sign-check
data:
  positive: {{ include "app.classifySign" 5 | quote }}
  zero: {{ include "app.classifySign" 0 | quote }}
  negative: {{ include "app.classifySign" -3 | quote }}
