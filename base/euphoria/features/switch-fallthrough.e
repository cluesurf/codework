function permissions(sequence role)
    sequence perms = {}
    switch role with fallthru do
        case "admin" then
            perms = append(perms, "delete")
        case "editor" then
            perms = append(perms, "write")
        case "viewer" then
            perms = append(perms, "read")
    end switch
    return perms
end function

sequence p = permissions("admin")
printf(1, "%s %s %s\n", {p[1], p[2], p[3]})
