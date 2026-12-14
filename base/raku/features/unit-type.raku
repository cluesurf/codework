sub recordPing(--> Nil) {
    Nil
}

sub verifyUnit(--> Bool) {
    my $done := recordPing();
    $done === Nil
}

say verifyUnit();
