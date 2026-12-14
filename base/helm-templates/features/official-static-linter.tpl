{{/* `helm lint` validates chart templates, values, and metadata statically */}}
{{- $flag := .Values.enabled | default true -}}
apiVersion: v1
kind: ConfigMap
metadata:
  name: {{ .Release.Name }}-linted
data:
  active: {{ if $flag }}"yes"{{ else }}"no"{{ end }}
