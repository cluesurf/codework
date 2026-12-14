import triton
import triton.language as tl

def greet(name: str, punctuation: str = "!") -> str:
    return f"Hello, {name}{punctuation}"

default_msg = greet("Ada")
custom_msg = greet("Ada", "?")
