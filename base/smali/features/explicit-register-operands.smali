.class public Lexample/Registers;
.super Ljava/lang/Object;

# Add parameter registers p0 and p1 directly into virtual register v0
.method public static addRegisters(II)I
    .locals 1
    add-int v0, p0, p1
    return v0
.end method
