.class public Lexample/Search;
.super Ljava/lang/Object;

.method public static firstEven([I)I
    .locals 4
    const/4 v0, 0x0
    array-length v1, p0
:loop
    if-ge v0, v1, :not_found
    aget v2, p0, v0
    and-int/lit8 v3, v2, 0x1
    if-nez v3, :next
    return v2
:next
    add-int/lit8 v0, v0, 0x1
    goto :loop
:not_found
    const/4 v0, -0x1
    return v0
.end method
