point_struct := struct:
    X : int = 1

point_class := class:
    var X : int = 1

CompareSemantics() : tuple(int, int, int, int) =
    OriginalStruct := point_struct{X := 1}
    var CopyStruct : point_struct = OriginalStruct
    set CopyStruct = point_struct{X := 99}

    OriginalClass := point_class{X := 1}
    CopyClass := OriginalClass
    set CopyClass.X = 99

    # OriginalStruct.X stays 1 while OriginalClass.X becomes 99.
    (OriginalStruct.X, CopyStruct.X, OriginalClass.X, CopyClass.X)
