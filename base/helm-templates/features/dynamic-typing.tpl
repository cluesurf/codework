{{- $slot := 10 -}}
{{- $sum := add $slot 5 -}}
{{- $slot = "ten" -}}
{{- $length := len $slot -}}
sum: {{ $sum }}
length: {{ $length }}
