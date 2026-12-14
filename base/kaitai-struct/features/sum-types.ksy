meta:
  id: shape_record
  endian: le
seq:
  - { id: kind, type: u1, enum: shape_kind }
  - id: body
    type:
      switch-on: kind
      cases:
        'shape_kind::circle': circle
        'shape_kind::rectangle': rectangle
instances:
  area:
    value: >-
      kind == shape_kind::circle
      ? 3.141592653589793 * body.as<circle>.radius * body.as<circle>.radius
      : body.as<rectangle>.width * body.as<rectangle>.height
types:
  circle: { seq: [{ id: radius, type: f8 }] }
  rectangle: { seq: [{ id: width, type: f8 }, { id: height, type: f8 }] }
enums:
  shape_kind: { 0: circle, 1: rectangle }
