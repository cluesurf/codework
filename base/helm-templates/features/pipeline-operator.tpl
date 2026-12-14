{{- $raw := " ada lovelace " -}}
{{- $formatted := $raw | trim | splitList " " | join " " | title -}}
fullName: {{ $formatted | quote }}
