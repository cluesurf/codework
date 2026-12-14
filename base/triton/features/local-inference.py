import triton
import triton.language as tl

def summarize():
    count = 42
    scores = [1.5, 2.5]
    return count + len(scores)
