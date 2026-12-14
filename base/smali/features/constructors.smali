.class public Lexample/Rectangle;
.super Ljava/lang/Object;

.field public final width:I
.field public final height:I
.field public final area:I

.method public constructor <init>(II)V
    .locals 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    if-lez p1, :invalid
    if-lez p2, :invalid
    iput p1, p0, Lexample/Rectangle;->width:I
    iput p2, p0, Lexample/Rectangle;->height:I
    mul-int v0, p1, p2
    iput v0, p0, Lexample/Rectangle;->area:I
    return-void
:invalid
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "dimensions must be positive"
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method
