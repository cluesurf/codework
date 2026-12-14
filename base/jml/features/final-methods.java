class FinalMethods {
    static class TokenIssuer {
        //@ ensures \result.equals("SHA-256");
        //@ pure
        final String algorithm() {
            return "SHA-256";
        }

        String label() {
            return "default";
        }
    }

    static final class CustomIssuer extends TokenIssuer {
        @Override String label() { return "custom"; }
        // @Override String algorithm() { return "MD5"; } // compile error: cannot override final method
    }

    public static void main(String[] args) {
        CustomIssuer issuer = new CustomIssuer();
        System.out.println(issuer.algorithm() + " " + issuer.label());
    }
}
