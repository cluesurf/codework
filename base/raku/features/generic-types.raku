sub firstOrDefault(Positional[::T] $items, T $fallback --> T) {
    $items.elems ?? $items[0] !! $fallback
}

my Int @numbers = 10, 20;
my Str @empty;

say firstOrDefault(@numbers, 0);
say firstOrDefault(@empty, 'none');
