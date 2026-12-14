import triton
import triton.language as tl

greeting = "Hello, \"world\"\n"
has_quote = '"' in greeting
ends_with_lf = greeting.endswith("\n")
assert has_quote and ends_with_lf
