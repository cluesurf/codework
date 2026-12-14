{{- $address := `Line 1
Line 2` -}}
address: |
{{ $address | indent 2 }}
