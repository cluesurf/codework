[indent=4]

init
    address : string = """Line 1
Line 2"""
    assert (address == "Line 1\nLine 2")
    print ("%s", address)
