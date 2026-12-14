sub describeAny(Mu $value --> Str) {
    given $value {
        when Bool { $_ ?? 'true' !! 'false' }
        when Int  { $_.Str }
        when Str  { $_ }
        default   { $_.gist }
    }
}

say describeAny(42);
say describeAny('ok');
say describeAny(True);
