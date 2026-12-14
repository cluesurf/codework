class SignLogger extends Object;

function RecordSign(int N, out array<string> Log) {
    if (N > 0) {
        Log.AddItem("pos");
    } else if (N == 0) {
        Log.AddItem("zero");
    } else {
        Log.AddItem("neg");
    }
}
