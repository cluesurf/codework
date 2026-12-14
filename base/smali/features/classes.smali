.class public Lexample/BankAccount;
.super Ljava/lang/Object;

.field public owner:Ljava/lang/String;
.field public balance:I

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lexample/BankAccount;->owner:Ljava/lang/String;
    iput p2, p0, Lexample/BankAccount;->balance:I
    return-void
.end method

.method public deposit(I)I
    .locals 1
    iget v0, p0, Lexample/BankAccount;->balance:I
    add-int/2addr v0, p1
    iput v0, p0, Lexample/BankAccount;->balance:I
    return v0
.end method
