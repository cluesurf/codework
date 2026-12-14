.class public Lexample/Signs;
.super Ljava/lang/Object;

.method public static recordSign(ILjava/util/List;)V
    .locals 1
    if-lez p0, :check_zero
    const-string v0, "pos"
    goto :append
:check_zero
    if-nez p0, :neg
    const-string v0, "zero"
    goto :append
:neg
    const-string v0, "neg"
:append
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method
