vim9script

class TrackedBuffer
    public var label: string
    def new(this.label)
    enddef
endclass

var first: TrackedBuffer = TrackedBuffer.new('alpha')
var second: TrackedBuffer = first
first = null_object  # object stays alive through second
echo second.label
second = null_object # reference count drops to zero and frees buffer
