{{- define "app.findCity" -}}
  {{- $cities := dict "BKY" "Berkeley" -}}
  {{- $found := get $cities . -}}
  {{- if $found -}}{{ $found }}{{- else -}}unknown{{- end -}}
{{- end -}}
bky: {{ include "app.findCity" "BKY" }}
zzz: {{ include "app.findCity" "ZZZ" }}
