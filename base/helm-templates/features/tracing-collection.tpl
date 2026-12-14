{{/* Go runtime tracing GC reclaims cyclic orphans while keeping reachable dicts */}}
{{- $tail := dict "name" "tail" -}}
{{- $middle := dict "name" "middle" "next" $tail -}}
{{- $head := dict "name" "head" "next" $middle -}}
{{- $orphanA := dict "name" "A" -}}
{{- $orphanB := dict "name" "B" "peer" $orphanA -}}
{{- $_ := set $orphanA "peer" $orphanB -}}
{{- $orphanA = dict -}}
{{- $orphanB = dict -}}
reachableTail: {{ $head.next.next.name }}
