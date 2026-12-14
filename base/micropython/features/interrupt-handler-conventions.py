import micropython
from machine import Timer

micropython.alloc_emergency_exception_buf(100)
tick_count = 0


def timer_interrupt_handler(timer):
    global tick_count
    tick_count += 1


timer = Timer(0)
timer.init(
    period=100,
    mode=Timer.PERIODIC,
    callback=timer_interrupt_handler,
    hard=True,
)
