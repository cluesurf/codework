meta:
  id: circle_metrics
  endian: le
params:
  - id: radius
    type: f8
instances:
  circle_area:
    value: 3.141592653589793 * radius * radius
  pos_infinity:
    value: 1.0 / 0.0
  not_a_number:
    value: 0.0 / 0.0
  nan_not_equal:
    value: not_a_number != not_a_number
