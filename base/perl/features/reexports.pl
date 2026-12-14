use v5.40;

package MathInternal {
    use Exporter "import";
    our @EXPORT_OK;
    BEGIN { @EXPORT_OK = qw(clamp); }

    sub clamp($x, $lo, $hi) {
        return $lo if $x < $lo;
        return $hi if $x > $hi;
        return $x;
    }
}

package Prelude {
    use Exporter "import";
    our @EXPORT_OK;
    BEGIN {
        MathInternal->import("clamp");
        @EXPORT_OK = qw(clamp);
    }
}

BEGIN { Prelude->import("clamp"); }

say clamp(15, 0, 10);
say clamp(-2, 0, 10);
