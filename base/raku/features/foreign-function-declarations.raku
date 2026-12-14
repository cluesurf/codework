use NativeCall;

sub c-abs(int32 $value --> int32) is native is symbol('abs') { * }

say c-abs(-42);
say c-abs(17);
