function platform_sep()
    ifdef WINDOWS then
        return "\\"
    elsedef
        return "/"
    end ifdef
end function

puts(1, "Separator: " & platform_sep() & "\n")
