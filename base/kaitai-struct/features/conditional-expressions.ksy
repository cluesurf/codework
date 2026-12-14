meta:
  id: temperature_tier
  endian: le
params:
  - id: temp
    type: s4
instances:
  tier:
    value: 'temp >= 30 ? "hot" : (temp >= 15 ? "mild" : "cold")'
