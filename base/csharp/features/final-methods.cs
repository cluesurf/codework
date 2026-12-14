using System;

var issuer = new CustomIssuer();
Console.WriteLine($"{issuer.Label()}: {issuer.Algorithm()}");

class BaseIssuer
{
    public virtual string Algorithm() => "SHA-256";
    public virtual string Label() => "base";
}

class TokenIssuer : BaseIssuer
{
    public sealed override string Algorithm() => "SHA-256";
}

sealed class CustomIssuer : TokenIssuer
{
    public override string Label() => "custom";
    // public override string Algorithm() => "MD5"; // CS0239: cannot override sealed member
}
