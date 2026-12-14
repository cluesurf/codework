import ballerina/io;

function scopedSum() returns int {
    fork {
        worker left returns int {
            return 2 * 21;
        }
        worker right returns int {
            return 1 + 1;
        }
    }
    record {| int left; int right; |} results = wait {left, right};
    return results.left + results.right;
}

public function main() {
    io:println(scopedSum());
}
