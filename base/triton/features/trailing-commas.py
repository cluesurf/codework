import triton
import triton.language as tl

colors = [
    "red",
    "green",
    "blue",
]

def join_two(
    first,
    second,
):
    return first + " " + second
