{{/* Dependencies declared in Chart.yaml (^1.0.0) are pinned in Chart.lock via `helm dependency build` */}}
apiVersion: v1
kind: ConfigMap
metadata:
  name: dependency-lock
data:
{{- range .Chart.Dependencies }}
  {{ .Name }}: {{ .Version | quote }}
{{- end }}
