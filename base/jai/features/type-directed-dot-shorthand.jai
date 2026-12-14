#import "Basic";

Status :: enum {
    PENDING;
    READY;
    FAILED;
}

describe :: (status: Status) -> string {
    #complete if status == {
        case .PENDING; return "pending";
        case .READY;   return "ready";
        case .FAILED;  return "failed";
    }
}

main :: () {
    print("%\n", describe(.READY));
}
