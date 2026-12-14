function format_status --argument-names name unread_count
    echo "Hello, $name ($unread_count unread)"
end

format_status "Ada" 3
