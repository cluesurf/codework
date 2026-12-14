import triton
import triton.language as tl

@triton.jit
def add_ten_locally(amount):
    amount = amount + 10
    return amount

@triton.jit
def caller_kernel(res_ptr, price_ptr):
    price = 50
    result = add_ten_locally(price)
    tl.store(res_ptr, result)
    tl.store(price_ptr, price)
