import triton
import triton.language as tl

def pick_label(flag: bool) -> str:
    if flag:
        label = "active"
    else:
        label = "idle"
    return label
