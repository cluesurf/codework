Imports System
Imports System.Linq
Imports System.Xml.Linq

Module Program
    Sub Main()
        Dim company As XElement =
            <company>
                <department name="Eng">
                    <person>Ada</person>
                    <person>Ben</person>
                </department>
            </company>

        Dim ben As XElement = company...<person>.First(Function(node) node.Value = "Ben")
        Dim departmentName As String = ben.Parent.@name
        Dim precedingPerson As String = ben.ElementsBeforeSelf("person").Last().Value
        Console.WriteLine($"{departmentName}, {precedingPerson}")
    End Sub
End Module
