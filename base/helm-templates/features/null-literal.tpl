{{- define "app.displayName" -}}
  {{- if kindIs "invalid" . -}}
guest
  {{- else -}}
{{ . }}
  {{- end -}}
{{- end -}}
{{- $values := dict "empty" "" -}}
fromNull: {{ include "app.displayName" (index $values "nickname") | quote }}
fromEmpty: {{ include "app.displayName" (index $values "empty") | quote }}
