.class public Lexample/Widths;
.super Ljava/lang/Object;

# Dalvik field descriptors fix exact bit widths: B=8-bit, C=16-bit unsigned, J=64-bit
.field public static final SMALL:B = 0x7ft
.field public static final PORT:C = '\uffff'
.field public static final COUNTER:J = 0xe8d4a51000L

.method public static byteSizes()[I
    .locals 4
    const/4 v0, 0x3
    new-array v1, v0, [I
    const/4 v2, 0x0
    const/4 v3, 0x1
    aput v3, v1, v2
    const/4 v2, 0x1
    const/4 v3, 0x2
    aput v3, v1, v2
    const/4 v2, 0x2
    const/16 v3, 0x8
    aput v3, v1, v2
    return-object v1
.end method
