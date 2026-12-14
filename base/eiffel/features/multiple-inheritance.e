class PRINTABLE
feature
    print_label: STRING do Result := "label" end
end

class SERIALIZABLE
feature
    to_bytes: ARRAY [INTEGER] do Result := <<1, 2>> end
end

class DOCUMENT
inherit
    PRINTABLE
    SERIALIZABLE
end
