set dropLog {}
oo::class create TrackedBuffer {
    variable label refs
    constructor {name} { set label $name; set refs 1 }
    method retain {} { incr refs; return [self] }
    method release {} { incr refs -1; if {$refs == 0} { my destroy } }
    destructor { global dropLog; lappend dropLog $label }
}

set first [TrackedBuffer new "alpha"]
set second [$first retain]
$first release
puts "after first: $dropLog"
$second release
puts "after second: $dropLog"
