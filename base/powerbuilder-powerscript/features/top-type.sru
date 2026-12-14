public function string of_describe_any (any aa_value);
CHOOSE CASE Lower(ClassName(aa_value))
    CASE "integer", "long", "longlong"
        RETURN "int"
    CASE "string"
        RETURN "string"
    CASE "boolean"
        RETURN "bool"
    CASE ELSE
        RETURN ClassName(aa_value)
END CHOOSE
end function

string ls_a = of_describe_any(42)
string ls_b = of_describe_any("ok")
string ls_c = of_describe_any(TRUE)
