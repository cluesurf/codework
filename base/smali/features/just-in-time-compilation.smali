.class public Lexample/HotLoop;
.super Ljava/lang/Object;

# ART JIT profiles and compiles this hot loop into native code at runtime
.method public static sumStep(I)J
    .locals 5
    const-wide/16 v0, 0x0
    const/4 v2, 0x1
:loop
    if-gt v2, p0, :done
    int-to-long v3, v2
    add-long/2addr v0, v3
    add-int/lit8 v2, v2, 0x1
    goto :loop
:done
    return-wide v0
.end method
