namespace Example {
    function Classify(temp : Int) : String {
        let tier = if temp >= 30 {
            "hot"
        } elif temp >= 15 {
            "mild"
        } else {
            "cold"
        };
        return tier;
    }

    @EntryPoint()
    function Main() : (String, String, String) {
        return (Classify(32), Classify(20), Classify(5));
    }
}
