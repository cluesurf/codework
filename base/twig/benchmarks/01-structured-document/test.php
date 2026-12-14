<?php
declare(strict_types=1);

$autoloadCandidates = [
    __DIR__ . '/vendor/autoload.php',
    getcwd() . '/vendor/autoload.php',
];
foreach ($autoloadCandidates as $autoloadPath) {
    if (is_file($autoloadPath)) {
        require_once $autoloadPath;
        break;
    }
}

$codePath = $argv[1] ?? (__DIR__ . '/code.twig');
$source = file_get_contents($codePath);
if ($source === false) {
    fwrite(STDERR, "failed to read template\n");
    exit(1);
}

$loader = new \Twig\Loader\ArrayLoader(['template.twig' => $source]);
$twig = new \Twig\Environment($loader, [
    'autoescape' => 'html',
    'strict_variables' => true,
]);

$renderedHtml = $twig->render('template.twig', [
    'title' => 'Prime Sieve Summary',
    'constraint' => 'Bounds: 2 <= n < 1000000 & limit > 1',
    'rows' => [
        ['language' => 'Rust', 'median_microseconds' => 3369, 'peak_memory_kilobytes' => 2976, 'status' => 'pass'],
        ['language' => 'Go', 'median_microseconds' => 7840, 'peak_memory_kilobytes' => 6144, 'status' => 'pass'],
        ['language' => 'Python', 'median_microseconds' => 84210, 'peak_memory_kilobytes' => 14336, 'status' => 'pass'],
    ],
    'code_snippet' => 'for ($prime = 2; $prime * $prime <= $limit && $limit > 1; $prime += 1) {}',
    'formula' => 'T(n) = O(n log log n)',
]);

if (!str_contains($renderedHtml, '<h1>Prime Sieve Summary</h1>')) {
    throw new RuntimeException('missing heading');
}
if (!str_contains($renderedHtml, '2 &lt;= n &lt; 1000000 &amp; limit &gt; 1')) {
    throw new RuntimeException('missing escaped constraint');
}
if (!str_contains($renderedHtml, '3,369') || !str_contains($renderedHtml, '84,210')) {
    throw new RuntimeException('missing formatted numeric values');
}
if (!str_contains($renderedHtml, '<math display="block">')) {
    throw new RuntimeException('missing math block');
}

echo "pass\n";
