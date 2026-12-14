class LowDiskCondition is Exception {
    has Int $.free-megabytes;
    method message { "low disk: $.free-megabytes MB" }
}

sub checkDisk(Int $free-megabytes --> Str) {
    LowDiskCondition.new(:$free-megabytes).throw if $free-megabytes < 20;
    "checked:$free-megabytes"
}

my Str $result = do {
    CATCH {
        when LowDiskCondition {
            say "warn: {.free-megabytes}";
            .resume;
        }
    }
    checkDisk(12)
};

say $result;
