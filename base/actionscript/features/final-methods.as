package demo {
    public class TokenIssuer {
        public final function algorithm():String { return "SHA-256"; }
        public function label():String { return "default"; }
    }

    public class CustomIssuer extends TokenIssuer {
        public override function label():String { return "custom"; }
        // public override function algorithm():String { return "MD5"; } // compile error
    }
}
