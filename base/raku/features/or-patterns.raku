sub is-weekend(Str $day --> Bool) {
    given $day {
        when 'Sat' | 'Sun' { True }
        default            { False }
    }
}

say is-weekend('Sat');
say is-weekend('Sun');
say is-weekend('Mon');
