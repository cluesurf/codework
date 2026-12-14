type
  Metrics = object
    count: int
    ratio: float
    active: bool
    label: string

var metrics: Metrics
echo metrics.count, " ", metrics.ratio, " ", metrics.active, " '", metrics.label, "'"
