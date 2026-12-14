class YieldWorker extends Actor;

var array<string> Values;
var string Status;

function RecordValue(string Item) {
    Values.AddItem(Item);
}

auto state Working {
Begin:
    RecordValue("step-1");
    Sleep(0.01);
    RecordValue("step-2");
    Sleep(0.01);
    Status = "done";
}
