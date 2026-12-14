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

$emptyHtml = $twig->render('template.twig', ['runs' => [], 'theme' => 'dark']);
if (!str_contains($emptyHtml, 'data-theme="dark"') || !str_contains($emptyHtml, 'data-state="empty"')) {
    throw new RuntimeException('missing empty state attributes');
}
if (!str_contains($emptyHtml, 'No benchmark runs recorded') || !str_contains($emptyHtml, 'data-status="empty"')) {
    throw new RuntimeException('missing empty message or badge');
}

$populatedHtml = $twig->render('template.twig', [
    'runs' => [
        ['language' => 'Rust', 'median_microseconds' => 3369, 'status' => 'pass'],
        ['language' => 'Python', 'median_microseconds' => 84210, 'status' => 'fail'],
    ],
    'theme' => 'light',
]);
if (!str_contains($populatedHtml, 'data-state="populated"')) {
    throw new RuntimeException('missing populated state');
}
if (!str_contains($populatedHtml, 'data-status="pass"') || !str_contains($populatedHtml, 'data-status="fail"')) {
    throw new RuntimeException('missing status badges');
}
if (!str_contains($populatedHtml, '3,369 us')) {
    throw new RuntimeException('missing formatted timing');
}

echo "pass\n";
