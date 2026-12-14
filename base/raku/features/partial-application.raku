sub formatTag(Str $prefix, Str $text --> Str) {
    $prefix ~ $text
}

my &infoLog = &formatTag.assuming('[info] ');
say infoLog('ready');
