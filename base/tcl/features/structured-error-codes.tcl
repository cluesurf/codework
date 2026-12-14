try {
    set number 0
    incr number "abc"
} trap {TCL VALUE NUMBER} {message options} {
    set code [dict get $options -errorcode]
    puts "errorCode=$code"
    puts "message=$message"
}
