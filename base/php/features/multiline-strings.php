<?php

declare(strict_types=1);

$address = "Line 1
Line 2";

$lines = explode("\n", $address);
echo count($lines) . PHP_EOL;
echo $address . PHP_EOL;
