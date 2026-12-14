{{/* Paired with Chart.yaml (name: hello-demo) built via `helm package .` */}}
apiVersion: v1
kind: ConfigMap
metadata:
  name: {{ .Chart.Name | default "hello-demo" }}
  labels:
    app.kubernetes.io/version: {{ .Chart.Version | default "0.1.0" | quote }}
