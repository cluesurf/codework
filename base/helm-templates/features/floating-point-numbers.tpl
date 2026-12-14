{{- $radius := 2.5 -}}
{{- $area := mulf 3.141592653589793 $radius $radius -}}
{{- $inf := divf 1.0 0.0 -}}
{{- $nan := divf 0.0 0.0 -}}
area: {{ $area }}
infinity: {{ $inf }}
nanSelfEqual: {{ eq $nan $nan }}
