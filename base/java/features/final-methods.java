public class FinalMethods {
    static class TokenIssuer {
        final String algorithm() { return "SHA-256"; }
        String label() { return "base"; }
    }

    static class CustomIssuer extends TokenIssuer {
        @Override
        String label() { return "custom"; }
        // Overriding algorithm() fails compilation: overridden method is final.
    }

    public static void main(String[] args) {
        CustomIssuer issuer = new CustomIssuer();
        System.out.println(issuer.algorithm() + " " + issuer.label());
    }
}
