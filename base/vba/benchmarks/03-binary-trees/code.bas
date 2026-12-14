Attribute VB_Name = "Code"
Option Explicit

Public Function MakeTree(ByVal depth As Long) As Collection
    Dim node As Collection
    Set node = New Collection
    If depth > 0 Then
        node.Add MakeTree(depth - 1)
        node.Add MakeTree(depth - 1)
    End If
    Set MakeTree = node
End Function

Public Function CheckTree(ByVal node As Collection) As Long
    If node.Count = 0 Then
        CheckTree = 1
    Else
        CheckTree = 1 + CheckTree(node(1)) + CheckTree(node(2))
    End If
End Function

Public Function RunBinaryTrees(ByVal maxDepth As Long) As String
    Dim minDepth As Long
    Dim effectiveMax As Long
    Dim stretchDepth As Long
    Dim lines As String

    minDepth = 4
    effectiveMax = maxDepth
    If effectiveMax < minDepth + 2 Then effectiveMax = minDepth + 2
    stretchDepth = effectiveMax + 1

    Dim stretchTree As Collection
    Set stretchTree = MakeTree(stretchDepth)
    lines = "stretch tree of depth " & CStr(stretchDepth) & vbTab & " check: " & CStr(CheckTree(stretchTree)) & vbLf
    Set stretchTree = Nothing

    Dim longLived As Collection
    Set longLived = MakeTree(effectiveMax)

    Dim depth As Long
    Dim iterations As Long
    Dim i As Long
    Dim total As Variant
    For depth = minDepth To effectiveMax Step 2
        iterations = CLng(2 ^ (effectiveMax - depth + minDepth))
        total = CDec(0)
        For i = 1 To iterations
            total = total + CDec(CheckTree(MakeTree(depth)))
        Next i
        lines = lines & CStr(iterations) & vbTab & " trees of depth " & CStr(depth) & vbTab & " check: " & CStr(total) & vbLf
    Next depth

    lines = lines & "long lived tree of depth " & CStr(effectiveMax) & vbTab & " check: " & CStr(CheckTree(longLived))
    RunBinaryTrees = lines
End Function
