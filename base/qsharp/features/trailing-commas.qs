namespace Example {
    function JoinTwo(
        first : String,
        second : String,
    ) : String {
        return $"{first}-{second}";
    }

    @EntryPoint()
    function Main() : (Int, String) {
        let colors = [
            "red",
            "green",
            "blue",
        ];
        return (Length(colors), JoinTwo("red", "blue",));
    }
}
