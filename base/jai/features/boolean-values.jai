#import "Basic";

main :: () {
    is_ready  := true;
    has_error := false;
    can_run   := is_ready && !has_error;
    failed    := !is_ready || has_error;
    compare   := false || (3 > 5);
    is_bool   := type_of(is_ready) == bool;
    print("can_run=% failed=% compare=% is_bool=%\n", can_run, failed, compare, is_bool);
}
