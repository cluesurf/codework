namespace Example {
    function FormatTag(prefix : String, text : String) : String {
        return $"{prefix}{text}";
    }

    @EntryPoint()
    function Main() : String {
        let infoLog = FormatTag("[info] ", _);
        return infoLog("ready");
    }
}
