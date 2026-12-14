func logHere() -> String {
    "\(#fileID):\(#line)"
}

print(logHere())
