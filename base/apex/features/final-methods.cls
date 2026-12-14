public class TokenIssuerDemo {
    public virtual class TokenIssuer {
        // Methods are non-virtual (final) by default in Apex
        public String algorithm() { return 'SHA-256'; }
        public virtual String label() { return 'default'; }
    }

    public class CustomIssuer extends TokenIssuer {
        public override String label() { return 'custom'; }
        // Attempting 'public override String algorithm()' is rejected at compile time
    }
}
