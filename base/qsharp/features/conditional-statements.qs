namespace Example {
    function RecordSign(n : Int, log : String[]) : String[] {
        mutable updated = log;
        if n > 0 {
            set updated += ["pos"];
        } elif n == 0 {
            set updated += ["zero"];
        } else {
            set updated += ["neg"];
        }
        return updated;
    }

    @EntryPoint()
    function Main() : (String[], String[], String[]) {
        return (RecordSign(4, []), RecordSign(0, []), RecordSign(-9, []));
    }
}
