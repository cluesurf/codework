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

$codePath = $argv[1] ?? (__DIR__ . '/code.blade.php');
$buildDirectory = $argv[2] ?? sys_get_temp_dir();
if (!is_dir($buildDirectory)) {
    mkdir($buildDirectory, 0777, true);
}

$source = file_get_contents($codePath);
if ($source === false) {
    fwrite(STDERR, "failed to read template\n");
    exit(1);
}

$filesystem = new \Illuminate\Filesystem\Filesystem();
$compiler = new \Illuminate\View\Compilers\BladeCompiler($filesystem, $buildDirectory);
$compiledPhp = $compiler->compileString($source);
$compiledPath = $buildDirectory . '/compiled-02.php';
file_put_contents($compiledPath, $compiledPhp);

$render = static function (string $filePath, array $variables): string {
    $__env = new class {
        private array $loopStack = [];

        public function addLoop(array $data): void
        {
            $count = count($data);
            $this->loopStack[] = (object) [
                'iteration' => 0,
                'index' => 0,
                'remaining' => $count,
                'count' => $count,
                'first' => true,
                'last' => $count === 1,
                'depth' => count($this->loopStack) + 1,
            ];
        }

        public function incrementLoopIndices(): void
        {
            $loop = $this->loopStack[count($this->loopStack) - 1];
            $loop->iteration += 1;
            $loop->index = $loop->iteration - 1;
            $loop->remaining = $loop->count - $loop->iteration;
            $loop->first = $loop->iteration === 1;
            $loop->last = $loop->iteration === $loop->count;
        }

        public function getLastLoop(): object
        {
            return $this->loopStack[count($this->loopStack) - 1];
        }

        public function popLoop(): void
        {
            array_pop($this->loopStack);
        }
    };
    extract($variables, EXTR_SKIP);
    ob_start();
    require $filePath;
    return (string) ob_get_clean();
};

$emptyHtml = $render($compiledPath, ['runs' => [], 'theme' => 'dark']);
if (!str_contains($emptyHtml, 'data-theme="dark"') || !str_contains($emptyHtml, 'data-state="empty"')) {
    throw new RuntimeException('missing empty state attributes');
}
if (!str_contains($emptyHtml, 'No benchmark runs recorded') || !str_contains($emptyHtml, 'data-status="empty"')) {
    throw new RuntimeException('missing empty message or badge');
}

$populatedHtml = $render($compiledPath, [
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
