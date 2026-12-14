meta:
  id: formatter_main
  endian: le
params:
  - { id: x, type: s4 }
seq:
  - { id: csv_out, type: csv(x) }
  - { id: tsv_out, type: tsv(x) }
types:
  csv:
    params: [{ id: v, type: s4 }]
    instances:
      format: { value: 'v.to_s + ","' }
  tsv:
    params: [{ id: v, type: s4 }]
    instances:
      format: { value: 'v.to_s + "\t"' }
