capture program drop format_status
program define format_status, rclass
    args name unread_count
    return local text "Hello, `name' (`unread_count' unread)"
end

format_status Ada 3
display "`r(text)'"
