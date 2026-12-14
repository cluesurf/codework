sub http-label(Int $code --> Str) {
    given $code {
        when 200 { 'ok' }
        when 404 { 'not_found' }
        when 500 { 'server_error' }
        default  { 'other' }
    }
}

say http-label(200);
say http-label(404);
say http-label(418);
