package LegacyLib {
    use v5.12;

    sub greet {
        return "hello";
    }
}

package ModernApp {
    use v5.40;

    sub run($prefix = "") {
        return $prefix . LegacyLib::greet();
    }
}

use v5.40;
say ModernApp::run();
