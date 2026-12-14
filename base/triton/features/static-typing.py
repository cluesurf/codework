import triton
import triton.language as tl

@triton.jit
def line_total_kernel(price_ptr, qty_ptr, out_ptr):
    unit_price: tl.int32 = tl.load(price_ptr).to(tl.int32)
    quantity: tl.int32 = tl.load(qty_ptr).to(tl.int32)
    tl.static_assert(unit_price.dtype == tl.int32)
    tl.static_assert(quantity.dtype == tl.int32)
    total: tl.int32 = unit_price * quantity
    tl.store(out_ptr, total)
