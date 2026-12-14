<?php

declare(strict_types=1);

$smallBytes = pack('c', 127);
$portBytes = pack('v', 65535);
$counterBytes = pack('q', 1_000_000_000_000);

$small = unpack('cvalue', $smallBytes)['value'];
$port = unpack('vvalue', $portBytes)['value'];
$counter = unpack('qvalue', $counterBytes)['value'];

echo 'Int8: ' . strlen($smallBytes) . " byte, value={$small}" . PHP_EOL;
echo 'UInt16: ' . strlen($portBytes) . " bytes, value={$port}" . PHP_EOL;
echo 'Int64: ' . strlen($counterBytes) . " bytes, value={$counter}" . PHP_EOL;
