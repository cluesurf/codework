namespace Example {
    struct OptionalString {
        HasValue : Bool,
        Value : String,
    }

    function FindCity(code : String) : OptionalString {
        if code == "BKY" {
            return new OptionalString { HasValue = true, Value = "Berkeley" };
        }
        return new OptionalString { HasValue = false, Value = "" };
    }

    function CityOrUnknown(code : String) : String {
        let found = FindCity(code);
        return if found.HasValue { found.Value } else { "unknown" };
    }

    @EntryPoint()
    function Main() : (String, String) {
        return (CityOrUnknown("BKY"), CityOrUnknown("ZZZ"));
    }
}
