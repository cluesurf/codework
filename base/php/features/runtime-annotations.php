<?php

declare(strict_types=1);

#[Attribute(Attribute::TARGET_METHOD)]
final readonly class Route
{
    public function __construct(public string $path) {}
}

final class HealthController
{
    #[Route('/health')]
    public function healthCheck(): string
    {
        return 'ok';
    }
}

$method = new ReflectionMethod(HealthController::class, 'healthCheck');
$route = $method->getAttributes(Route::class)[0]->newInstance();
echo $route->path . PHP_EOL;
