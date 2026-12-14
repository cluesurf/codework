using System;

static T Maximum<T>(T first, T second) where T : ISelfComparable<T> =>
    first.CompareTo(second) >= 0 ? first : second;

Console.WriteLine(Maximum(new Version(1, 9), new Version(2, 1)));
Console.WriteLine(Maximum(new Version(3, 0), new Version(3, 0)));

interface ISelfComparable<in TSelf> where TSelf : ISelfComparable<TSelf>
{
    int CompareTo(TSelf other);
}

readonly record struct Version(int Major, int Minor) : ISelfComparable<Version>
{
    public int CompareTo(Version other) =>
        Major != other.Major ? Major.CompareTo(other.Major) : Minor.CompareTo(other.Minor);
}
