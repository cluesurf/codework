{{- $cfg := dict "explicitZero" 0 -}}
{{- $zeroVal := index $cfg "explicitZero" -}}
{{- $nilVal := index $cfg "missing" -}}
withZero: {{ ternary 30 $zeroVal (kindIs "invalid" $zeroVal) }}
withNull: {{ ternary 30 $nilVal (kindIs "invalid" $nilVal) }}
