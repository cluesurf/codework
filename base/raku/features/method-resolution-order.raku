class Base {
    method trace { ['Base'] }
}

class Left is Base {
    method trace { ['Left', |callsame] }
}

class Right is Base {
    method trace { ['Right', |callsame] }
}

class Child is Left is Right {
    method trace { ['Child', |callsame] }
}

say Child.^mro.head(4).map(*.^name).join(', ');
say Child.new.trace.join(', ');
