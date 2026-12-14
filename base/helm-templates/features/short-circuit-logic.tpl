{{- define "app.safeDivides" -}}
  {{- and (ne .divisor 0) (eq (mod .dividend .divisor) 0) -}}
{{- end -}}
{{- $probeCount := 0 -}}
dividesZero: {{ include "app.safeDivides" (dict "divisor" 0 "dividend" 10) }}
shortOr: {{ or true (fail "unreachable right operand") }}
probeCount: {{ $probeCount }}
