Imports System
Imports System.Reflection

<AttributeUsage(AttributeTargets.Method)>
Public NotInheritable Class RouteAttribute
    Inherits Attribute
    Public ReadOnly Path As String

    Public Sub New(path As String)
        Me.Path = path
    End Sub
End Class

Public Class Endpoints
    <Route("/health")>
    Public Shared Function HealthCheck() As String
        Return "ok"
    End Function
End Class

Module Program
    Sub Main()
        Dim method As MethodInfo = GetType(Endpoints).GetMethod(NameOf(Endpoints.HealthCheck))
        Dim route As RouteAttribute = method.GetCustomAttribute(Of RouteAttribute)()
        Console.WriteLine(route.Path)
    End Sub
End Module
