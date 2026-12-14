{{- $label := "pi" -}}
{{- $value := 3.14159 -}}
{{- $row := printf "%-6s %.2f" $label $value -}}
row: {{ $row | quote }}
