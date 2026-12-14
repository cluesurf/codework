namespace Example {
    newtype Profile = (Name : String, Role : String, Active : Bool);

    @EntryPoint()
    function Main() : (String, String, Bool, String) {
        let original = Profile("Ada", "member", true);
        let promoted = original w/ Role <- "admin";
        return (promoted::Name, promoted::Role, promoted::Active, original::Role);
    }
}
