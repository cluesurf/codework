public class FinalMethods {
    static class TokenIssuer {
        public final String algorithm() {
            return "SHA-256";
        }

        public String label() {
            return "default";
        }
    }

    static class CustomIssuer extends TokenIssuer {
        @Override
        public String label() {
            return "custom";
        }
        // Overriding algorithm() is rejected at compile time.
    }
}
