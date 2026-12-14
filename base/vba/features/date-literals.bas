Option Explicit

Public Sub InspectLanding()
    Dim landing As Date
    landing = #7/20/1969#
    Debug.Print Year(landing)   ' 1969
    Debug.Print Month(landing)  ' 7
    Debug.Print Day(landing)    ' 20
End Sub
