.text
.global producer_publish
// producer_publish(x0 = &payload, x1 = &ready)
producer_publish:
    mov w2, #42
    str w2, [x0]
    mov w3, #1
    stlr w3, [x1]
    ret
.global consumer_read
// consumer_read(x0 = &payload, x1 = &ready) -> w0 = 42
consumer_read:
.Lspin:
    ldar w2, [x1]
    cbz w2, .Lspin
    ldr w0, [x0]
    ret
