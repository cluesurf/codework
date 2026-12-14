namespace Example {
    function FirstOrDefault<'T>(items : 'T[], fallback : 'T) : 'T {
        if Length(items) == 0 {
            return fallback;
        }
        return items[0];
    }

    @EntryPoint()
    function Main() : (Int, String) {
        let firstNum = FirstOrDefault([10, 20], 0);
        let emptyStrs : String[] = [];
        let firstStr = FirstOrDefault(emptyStrs, "none");
        return (firstNum, firstStr);
    }
}
