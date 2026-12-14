use v5.40;

package Stats {
    use Exporter "import";
    our @EXPORT_OK;
    BEGIN { @EXPORT_OK = qw(min max abs_value); }

    sub min($left, $right) { return $left < $right ? $left : $right; }
    sub max($left, $right) { return $left > $right ? $left : $right; }
    sub abs_value($value)  { return $value < 0 ? -$value : $value; }
}

BEGIN { Stats->import(qw(min max)); }

say min(3, 7);
say max(3, 7);
# abs_value was not imported into main, so calling abs_value(-3) is an error.
say main->can("abs_value") ? "imported" : "not imported";
