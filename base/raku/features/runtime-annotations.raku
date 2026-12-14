role Routed[Str $path] {
    method route-path(--> Str) { $path }
}

multi sub trait_mod:<is>(Routine $routine, Str :$route!) {
    $routine does Routed[$route];
}

sub healthCheck is route('/health') {
    'ok'
}

say &healthCheck.route-path;
say healthCheck();
