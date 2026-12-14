meta:
  id: name_normalizer
  endian: le
params:
  - id: raw
    type: str
instances:
  # Pure string transformation: Kaitai Struct exposes no clock, fs, or env primitives
  start_idx:
    value: 'raw.substring(0, 1) == " " ? 1 : 0'
  end_idx:
    value: 'raw.substring(raw.length - 1, raw.length) == " " ? raw.length - 1 : raw.length'
  normalize_name:
    value: raw.substring(start_idx, end_idx)
