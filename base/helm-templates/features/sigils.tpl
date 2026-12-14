{{- $count := 2 -}}
{{- $scores := list 10 20 -}}
{{- $meta := dict "active" 1 -}}
{{- $combined := add $count (len $scores) -}}
combined: {{ $combined }}
active: {{ get $meta "active" }}
