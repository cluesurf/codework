{{/* Full-line template comment above doubleValue definition */}}
{{- define "app.doubleValue" -}}
  {{- mul 2 . -}} {{/* multiply the input by 2 */}}
{{- end -}}
# Full-line YAML comment on rendered output
doubled: {{ include "app.doubleValue" 21 }} # produces 42
