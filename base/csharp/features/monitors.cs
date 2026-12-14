using System;
using System.Threading;

var slot = new BoundedSlot();
var producer = new Thread(() => slot.Put(99));
producer.Start();

int received = slot.Take();
producer.Join();
Console.WriteLine(received);

sealed class BoundedSlot
{
    private readonly object gate = new();
    private int? storedValue;

    public void Put(int value)
    {
        lock (gate)
        {
            while (storedValue.HasValue) Monitor.Wait(gate);
            storedValue = value;
            Monitor.PulseAll(gate);
        }
    }

    public int Take()
    {
        lock (gate)
        {
            while (!storedValue.HasValue) Monitor.Wait(gate);
            int value = storedValue.Value;
            storedValue = null;
            Monitor.PulseAll(gate);
            return value;
        }
    }
}
