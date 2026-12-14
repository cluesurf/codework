{{/* Named template indexed by helm-ls for hover docs and go-to-definition */}}
{{- define "app.greet" -}}
Hello, {{ . | default "Ada" }}!
{{- end -}}
greeting: {{ include "app.greet" .Values.name | quote }}
