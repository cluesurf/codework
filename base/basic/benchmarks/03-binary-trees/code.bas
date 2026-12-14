' Binary trees benchmark in structured BASIC (FreeBASIC)

Type TreeNode
    leftChild As TreeNode Ptr
    rightChild As TreeNode Ptr
End Type

Function MakeTree(ByVal depth As Long) As TreeNode Ptr
    Dim As TreeNode Ptr node = New TreeNode
    If depth <= 0 Then
        node->leftChild = 0
        node->rightChild = 0
    Else
        node->leftChild = MakeTree(depth - 1)
        node->rightChild = MakeTree(depth - 1)
    End If
    Return node
End Function

Function CheckTree(ByVal node As TreeNode Ptr) As LongInt
    If node->leftChild = 0 Then Return 1
    Return 1 + CheckTree(node->leftChild) + CheckTree(node->rightChild)
End Function

Sub DeleteTree(ByVal node As TreeNode Ptr)
    If node = 0 Then Exit Sub
    If node->leftChild <> 0 Then DeleteTree(node->leftChild)
    If node->rightChild <> 0 Then DeleteTree(node->rightChild)
    Delete node
End Sub

Function RunBinaryTrees(ByVal maxDepth As Long) As String
    Dim As Long minDepth = 4
    Dim As Long effectiveMax = maxDepth
    If effectiveMax < minDepth + 2 Then effectiveMax = minDepth + 2
    Dim As Long stretchDepth = effectiveMax + 1
    Dim As String tabChar = Chr(9)
    Dim As String nlChar = Chr(10)
    Dim As String output = ""

    Dim As TreeNode Ptr stretchTree = MakeTree(stretchDepth)
    output &= "stretch tree of depth " & Str(stretchDepth) & tabChar & " check: " & Str(CheckTree(stretchTree)) & nlChar
    DeleteTree(stretchTree)

    Dim As TreeNode Ptr longLived = MakeTree(effectiveMax)
    For depth As Long = minDepth To effectiveMax Step 2
        Dim As Long treeCount = 1 Shl (effectiveMax - depth + minDepth)
        Dim As LongInt total = 0
        For i As Long = 1 To treeCount
            Dim As TreeNode Ptr tempTree = MakeTree(depth)
            total += CheckTree(tempTree)
            DeleteTree(tempTree)
        Next
        output &= Str(treeCount) & tabChar & " trees of depth " & Str(depth) & tabChar & " check: " & Str(total) & nlChar
    Next

    output &= "long lived tree of depth " & Str(effectiveMax) & tabChar & " check: " & Str(CheckTree(longLived))
    DeleteTree(longLived)
    Return output
End Function
