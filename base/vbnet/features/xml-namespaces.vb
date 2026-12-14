Imports System
Imports System.Xml.Linq
Imports <xmlns:book="http://example.com/book">
Imports <xmlns:ui="http://example.com/ui">

Module Program
    Sub Main()
        Dim document As XElement =
            <page>
                <book:title>Signals</book:title>
                <ui:title>Catalog</ui:title>
            </page>

        Console.WriteLine(document.<book:title>.Value)
        Console.WriteLine(document.<ui:title>.Value)
    End Sub
End Module
