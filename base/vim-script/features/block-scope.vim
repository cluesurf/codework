vim9script

var total = 10
var innerTotal = 0
{
    var scoped = 25
    innerTotal = scoped
}
echo [innerTotal, total]
