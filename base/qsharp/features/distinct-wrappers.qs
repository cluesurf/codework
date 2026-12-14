namespace Example {
    newtype Celsius = Double;
    newtype Fahrenheit = Double;

    function IsBoiling(temp : Celsius) : Bool {
        return temp! >= 100.0;
    }

    @EntryPoint()
    function Main() : Bool {
        let boiling = Celsius(100.0);
        let other = Fahrenheit(100.0);
        let _ = other;
        // IsBoiling(other); // compile error: expected Celsius, found Fahrenheit
        return IsBoiling(boiling);
    }
}
