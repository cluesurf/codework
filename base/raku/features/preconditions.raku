sub safe-div(Int $a, Int $b --> Int) {
    PRE { $b != 0 }
    $a div $b
}

say safe-div(10, 2);

try {
    safe-div(10, 0);
    CATCH {
        when X::Phaser::PrePost { say 'precondition violation' }
    }
}
