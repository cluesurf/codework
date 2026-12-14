use v5.40;

package Dog {
    sub new($class)  { return bless {}, $class; }
    sub speak($self) { return "woof"; }
}

package Robot {
    sub new($class)  { return bless {}, $class; }
    sub speak($self) { return "beep"; }
}

sub announce($speaker) {
    return $speaker->speak();
}

say announce(Dog->new());
say announce(Robot->new());
