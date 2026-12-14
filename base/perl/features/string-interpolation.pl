use v5.40;

sub format_status($name, $unread_count) {
    return "Hello, $name ($unread_count unread)";
}

say format_status("Ada", 3);
