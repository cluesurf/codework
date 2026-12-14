use v5.40;

package Base {
    use mro "c3";
    sub new($class)  { return bless {}, $class; }
    sub trace($self) { return ["Base"]; }
}
package Left {
    use mro "c3";
    our @ISA = ("Base");
    sub trace($self) { return [ "Left", @{ $self->next::method() } ]; }
}
package Right {
    use mro "c3";
    our @ISA = ("Base");
    sub trace($self) { return [ "Right", @{ $self->next::method() } ]; }
}
package Child {
    use mro "c3";
    our @ISA = ("Left", "Right");
    sub trace($self) { return [ "Child", @{ $self->next::method() } ]; }
}

say join(", ", @{ mro::get_linear_isa("Child") });
say join(", ", @{ Child->new()->trace() });
