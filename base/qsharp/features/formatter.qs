// Formatted deterministically by the official Q# formatter (qsc / QDK):
namespace Example {
    function Greet(name : String) : String {
        return $"Hello, {name}!";
    }

    @EntryPoint()
    function Main() : String {
        return Greet("Ada");
    }
}
