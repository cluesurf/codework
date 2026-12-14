USING: classes.tuple kernel prettyprint sequences ;
IN: mixins

MIXIN: timestamped

GENERIC#: tag 1 ( obj text -- tagged )
M: timestamped tag nip "[2026] " prepend ;

TUPLE: note ;
TUPLE: alert ;

INSTANCE: note timestamped
INSTANCE: alert timestamped

note new "hello" tag .  ! "[2026] hello"
alert new "disk" tag .  ! "[2026] disk"
