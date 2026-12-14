{{- define "invoice.validate" -}}
  {{- $id := required "invoice.id string is required" .id -}}
  {{- if not (kindIs "string" $id) -}}{{ fail "invoice.id must be a string" }}{{- end -}}
  {{- if eq (len .items) 0 -}}{{ fail "invoice.items must be non-empty" }}{{- end -}}
  {{- range .items -}}
    {{- if not (or (kindIs "int" .) (kindIs "float64" .)) -}}{{ fail "item must be numeric" }}{{- end -}}
  {{- end -}}
valid: true
{{- end -}}
{{- include "invoice.validate" (dict "id" "INV-100" "items" (list 12 8)) -}}
