-- Character literals evaluate directly to their numeric Unicode code points.
def letter : u32 = 'A'
def omega : u32 = 'Ω'

def code_point (ch: u32) : u32 =
  ch

entry main : (u32, u32) =
  (code_point letter, code_point omega)
