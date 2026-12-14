# pragma version ^0.4.0

log_entries: public(DynArray[String[8], 16])

@external
def record_sign(n: int256):
    if n > 0:
        self.log_entries.append("pos")
    elif n == 0:
        self.log_entries.append("zero")
    else:
        self.log_entries.append("neg")
