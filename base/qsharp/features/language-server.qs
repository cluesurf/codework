// Official Q# Language Server (qsc LSP in the Azure Quantum Development Kit):
// Hover on Greet reports: function Greet(name : String) : String
namespace Example {
    function Greet(name : String) : String {
        return $"Hello, {name}!";
    }

    @EntryPoint()
    function Main() : String {
        return Greet("Ada");
    }
}
