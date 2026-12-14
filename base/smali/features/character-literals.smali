.class public Lexample/Chars;
.super Ljava/lang/Object;

.field public static final LETTER:C = 'A'
.field public static final OMEGA:C = '\u03a9'

.method public static codePoints()[I
    .locals 4
    const/4 v0, 0x2
    new-array v1, v0, [I
    const/4 v2, 0x0
    const/16 v3, 0x41
    aput v3, v1, v2
    const/4 v2, 0x1
    const/16 v3, 0x3a9
    aput v3, v1, v2
    return-object v1
.end method
