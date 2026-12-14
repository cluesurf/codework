sub resolveTimeout(Int $timeout --> Int:D) {
    $timeout // 30
}

say resolveTimeout(Int);
say resolveTimeout(0);
say resolveTimeout(10);
