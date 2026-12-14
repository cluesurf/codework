.class public Lexample/Radix;
.super Ljava/lang/Object;

.method public static allEqual42()Z
    .locals 4
    const-string v0, "101010"
    const/4 v1, 0x2
    invoke-static {v0, v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v0
    const-string v1, "52"
    const/16 v2, 0x8
    invoke-static {v1, v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v1
    const/16 v2, 0x2a
    if-ne v0, v2, :false_branch
    if-ne v1, v2, :false_branch
    const/4 v3, 0x1
    return v3
:false_branch
    const/4 v3, 0x0
    return v3
.end method
