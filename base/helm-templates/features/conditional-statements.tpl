{{- $log := list -}}
{{- range $n := list 5 0 -3 -}}
  {{- if gt $n 0 -}}
    {{- $log = append $log "pos" -}}
  {{- else if lt $n 0 -}}
    {{- $log = append $log "neg" -}}
  {{- else -}}
    {{- $log = append $log "zero" -}}
  {{- end -}}
{{- end -}}
log: {{ $log | toJson }}
