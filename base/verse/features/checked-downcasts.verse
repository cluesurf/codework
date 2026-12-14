base_value := class<abstract>{}

string_value := class(base_value):
    Text : string

int_value := class(base_value):
    Number : int

StringLengthOrMinusOne(Value : base_value) : int =
    if (AsString := string_value[Value]):
        AsString.Text.Length
    else:
        -1

RunCheckedDowncasts() : tuple(int, int) =
    First : base_value = string_value{Text := "hello"}
    Second : base_value = int_value{Number := 42}
    (StringLengthOrMinusOne(First), StringLengthOrMinusOne(Second))
