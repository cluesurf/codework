Imports System
Imports System.Linq
Imports System.Xml.Linq

Module Program
    Sub Main()
        Dim catalog As XElement =
            <catalog version="1">
                <book id="b1">
                    <title>Signals</title>
                </book>
            </catalog>

        Dim book As XElement = catalog.<book>.First()
        Console.WriteLine($"id={book.@id}, title={book.<title>.Value}")
    End Sub
End Module
