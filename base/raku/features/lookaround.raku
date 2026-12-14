sub extract-usd(Str $text) {
    $text.comb(rx/ <?after '$'> \d+ <?before ' USD'> /).Array
}

say extract-usd('price $45 USD or €30 EUR').raku;
say extract-usd('price $45 CAD').raku;
