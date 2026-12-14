namespace Example {
    // Managed classical heap values are traced and reclaimed automatically
    // once unreachable, while live references stay intact.
    struct Chain {
        Head : String,
        Middle : String,
        Tail : String,
    }

    function BuildTemporaryScratch() : Int {
        let orphan = ["orphanA", "orphanB"];
        return Length(orphan);
    }

    @EntryPoint()
    function Main() : String {
        let liveChain = new Chain { Head = "head", Middle = "middle", Tail = "tail" };
        let _ = BuildTemporaryScratch();
        return liveChain.Tail;
    }
}
