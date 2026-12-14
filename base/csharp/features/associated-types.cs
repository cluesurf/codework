using System;

static TItem ReadItem<TContainer, TItem>(TContainer container)
    where TContainer : IContainer<TItem> => container.Get();

var box = new IntBox(42);
Console.WriteLine(ReadItem<IntBox, int>(box));
Console.WriteLine(box.Get());

interface IContainer<out TItem>
{
    TItem Get();
}

readonly struct IntBox(int value) : IContainer<int>
{
    public int Get() => value;
}
