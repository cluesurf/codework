meta:
  id: sign_classifier
  endian: le
params:
  - id: n
    type: s4
instances:
  classify_sign:
    value: >-
      n > 0 ? "positive"
      : (n < 0 ? "negative" : "zero")
