{{- $scores := dict "ada" 95 "lin" 88 "sam" 91 -}}
{{- $_ := set $scores "lin" 92 -}}
linScore: {{ get $scores "lin" }}
