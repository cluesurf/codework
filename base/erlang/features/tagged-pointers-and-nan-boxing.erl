-module(tagged_pointers_and_nan_boxing).
-export([encode_int/1, encode_float/1, decode/1, demo/0]).

-define(QNAN_INT_TAG, 16#7FF80001).

encode_int(Value) when is_integer(Value) ->
    <<?QNAN_INT_TAG:32/unsigned-big, Value:32/signed-big>>.

encode_float(Value) when is_float(Value) ->
    <<Value:64/float-big>>.

decode(<<?QNAN_INT_TAG:32/unsigned-big, Value:32/signed-big>>) ->
    {int, Value};
decode(<<Value:64/float-big>>) ->
    {float, Value}.

demo() ->
    IntWord = encode_int(42),
    FloatWord = encode_float(3.5),
    {
        {decode(IntWord), byte_size(IntWord)},
        {decode(FloatWord), byte_size(FloatWord)}
    }.
