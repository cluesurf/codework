{{- define "app.isAllowedRole" -}}
  {{- has . (list "admin" "editor" "viewer") -}}
{{- end -}}
editorAllowed: {{ include "app.isAllowedRole" "editor" }}
guestAllowed: {{ include "app.isAllowedRole" "guest" }}
