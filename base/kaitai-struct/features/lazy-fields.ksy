meta:
  id: report
  endian: le
seq:
  - id: total
    type: u4
instances:
  # Instances in Kaitai Struct evaluate lazily on first read and memoize the result
  summary:
    value: '"total=" + total.to_s'
  cached_check:
    value: summary == summary
