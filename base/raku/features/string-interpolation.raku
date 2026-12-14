sub formatStatus(Str $name, Int $unread-count --> Str) {
    "Hello, $name ($unread-count unread)"
}

say formatStatus('Ada', 3);
say formatStatus('Lin', 0);
