FirstOrDefault(Items : []t, Fallback : t where t : type) : t =
    if (First := Items[0]):
        First
    else:
        Fallback

RunGenericTypes() : tuple(int, string) =
    FirstNum := FirstOrDefault(array{10, 20}, 0)
    EmptyList : []string = array{}
    FirstWord := FirstOrDefault(EmptyList, "none")
    (FirstNum, FirstWord)
