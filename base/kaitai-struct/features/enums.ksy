meta:
  id: traffic_signal
  endian: le
seq:
  - id: light
    type: u1
    enum: traffic_light
instances:
  next_light:
    value: >-
      light == traffic_light::red ? traffic_light::green
      : (light == traffic_light::green ? traffic_light::yellow : traffic_light::red)
enums:
  traffic_light:
    0: red
    1: yellow
    2: green
