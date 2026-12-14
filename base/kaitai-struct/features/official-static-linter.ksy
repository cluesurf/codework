# Checked statically by kaitai-struct-compiler (ksc) schema validator
meta:
  id: lint_example
  endian: le
params:
  - id: flag
    type: bool
instances:
  # Simplified from redundant 'flag == true' and with unused temp removed
  is_active:
    value: flag
