// Official Q# linter (qsc_linter) flags unused bindings and redundant comparisons:
//   let temp = 5;                       -> lint warning: unused variable
//   if flag == true { return true; }    -> lint warning: redundant boolean comparison
namespace Example {
    function CheckFlag(flag : Bool) : Bool {
        return flag;
    }

    @EntryPoint()
    function Main() : Bool {
        return CheckFlag(true);
    }
}
