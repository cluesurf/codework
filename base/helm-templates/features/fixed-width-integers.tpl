{{- $small := int 127 -}}
{{- $port := uint64 65535 -}}
{{- $counter := int64 1000000000000 -}}
small:
  value: {{ $small }}
  bits: 8
port:
  value: {{ $port }}
  bits: 16
counter:
  value: {{ $counter }}
  bits: 64
