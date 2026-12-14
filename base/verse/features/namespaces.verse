csv<public> := module:
    Format<public>(Items : []string) : string =
        if (First := Items[0], Second := Items[1]):
            "{First},{Second}"
        else:
            ""

tsv<public> := module:
    Format<public>(Items : []string) : string =
        if (First := Items[0], Second := Items[1]):
            "{First}\t{Second}"
        else:
            ""

RunNamespaces() : tuple(string, string) =
    Row := array{"a", "b"}
    (csv.Format(Row), tsv.Format(Row))
