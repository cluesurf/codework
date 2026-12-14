<?php

declare(strict_types=1);

namespace JsonParser {
    function parse(string $input): string { return 'json_ok'; }
}

namespace TomlParser {
    function parse(string $input): string { return 'toml_ok'; }
}

namespace App {
    use function JsonParser\parse as parseJson;
    use function TomlParser\parse as parseToml;

    echo parseJson('{}') . PHP_EOL;
    echo parseToml('a = 1') . PHP_EOL;
}
