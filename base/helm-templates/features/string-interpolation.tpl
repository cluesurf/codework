{{- define "app.formatStatus" -}}
Hello, {{ .name }} ({{ .unreadCount }} unread)
{{- end -}}
status: {{ include "app.formatStatus" (dict "name" "Ada" "unreadCount" 3) | quote }}
