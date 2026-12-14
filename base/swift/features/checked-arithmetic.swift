let ok = UInt8(200).addingReportingOverflow(50)
let overflow = UInt8(250).addingReportingOverflow(10)

print(ok.partialValue, ok.overflow)
print(overflow.partialValue, overflow.overflow)
