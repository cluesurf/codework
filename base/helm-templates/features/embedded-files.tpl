{{/* Reads version.txt bundled inside the chart archive at render time */}}
{{- $version := .Files.Get "version.txt" | trim | default "1.4.0" -}}
apiVersion: v1
kind: ConfigMap
metadata:
  name: app-version
data:
  version: {{ $version | quote }}
