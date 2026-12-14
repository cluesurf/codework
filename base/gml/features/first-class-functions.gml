var addOne = function(x) { return x + 1; };
var square = function(x) { return x * x; };
var pipeline = [addOne, square];

var value = 3;
for (var i = 0; i < array_length(pipeline); i++) {
    value = pipeline[i](value);
}
