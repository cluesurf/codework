{{- $isReady := true -}}
{{- $hasError := false -}}
andCheck: {{ and $isReady (not $hasError) }}
orCheck: {{ or (not $isReady) $hasError }}
isStrictBool: {{ kindIs "bool" $isReady }}
intIsBool: {{ kindIs "bool" 1 }}
