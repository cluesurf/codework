@:allow(Main)
class Vault {
    private var secretCode:Int;

    public function new(secretCode:Int) {
        this.secretCode = secretCode;
    }
}

class Outsider {
    public static function inspect(vault:Vault):String {
        // return Std.string(vault.secretCode); // Compile-time error: Cannot access private field
        return Std.string(Type.getClassName(Type.getClass(vault)));
    }
}

class Main {
    static function auditVault(vault:Vault):Int {
        return vault.secretCode;
    }

    static function main() {
        final vault = new Vault(7419);
        trace(auditVault(vault));
        trace(Outsider.inspect(vault));
    }
}
