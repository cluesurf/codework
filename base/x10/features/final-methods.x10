public class FinalMethods {
    static class TokenIssuer {
        public final def algorithm(): String {
            return "SHA-256";
        }

        public def label(): String {
            return "default";
        }
    }

    static class CustomIssuer extends TokenIssuer {
        public def label(): String {
            return "custom";
        }

        // public def algorithm(): String { return "MD5"; } // compile error: cannot override final method
    }

    public static def main(args: Rail[String]) {
        val issuer = new CustomIssuer();
        Console.OUT.println(issuer.label() + ":" + issuer.algorithm());
    }
}
