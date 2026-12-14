{{- define "app.addTenLocally" -}}
  {{- $amount := add . 10 -}}
  {{- $amount -}}
{{- end -}}
{{- $price := 50 -}}
returned: {{ include "app.addTenLocally" $price }}
originalPrice: {{ $price }}
