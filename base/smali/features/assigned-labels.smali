.class public Lexample/Dispatch;
.super Ljava/lang/Object;

.method public static branchByMode(I)I
    .locals 1
    packed-switch p0, :pswitch_data
    const/4 v0, 0x0
    return v0
:label_200
    const/16 v0, 0xc8
    return v0
:label_300
    const/16 v0, 0x12c
    return v0
:pswitch_data
    .packed-switch 0x1
        :label_200
        :label_300
    .end packed-switch
.end method
