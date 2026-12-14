{{- $sum := add 2 3 -}}
{{- if ne $sum 5 -}}{{ fail (printf "expected 5, got %d" $sum) }}{{- end -}}
apiVersion: v1
kind: Pod
metadata:
  name: {{ .Release.Name }}-add-test
  annotations:
    "helm.sh/hook": test
spec:
  restartPolicy: Never
  containers:
    - name: verify
      image: busybox:1.36
      command: ["sh", "-c", "test {{ $sum }} -eq 5"]
