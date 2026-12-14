.class public auto ansi BankAccount extends [System.Runtime]System.Object
{
  .field public string owner
  .field public int32 balance

  .method public hidebysig specialname rtspecialname instance void .ctor(string owner, int32 balance) cil managed
  {
    .maxstack 2
    ldarg.0
    call instance void [System.Runtime]System.Object::.ctor()
    ldarg.0
    ldarg.1
    stfld string BankAccount::owner
    ldarg.0
    ldarg.2
    stfld int32 BankAccount::balance
    ret
  }

  .method public hidebysig instance int32 Deposit(int32 amount) cil managed
  {
    .maxstack 3
    .locals init (int32 updated)
    ldarg.0
    ldarg.0
    ldfld int32 BankAccount::balance
    ldarg.1
    add
    dup
    stloc.0
    stfld int32 BankAccount::balance
    ldloc.0
    ret
  }
}
