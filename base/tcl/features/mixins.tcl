oo::class create Timestamped {
    method tag {text} {
        return "\[2026\] $text"
    }
}

oo::class create Note { mixin Timestamped }
oo::class create Alert { mixin Timestamped }

set note [Note new]
set alert [Alert new]
puts [$note tag "hello"]
puts [$alert tag "disk"]
