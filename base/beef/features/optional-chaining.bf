using System;

namespace Demo;

class ProfileInfo
{
    public StringView? City;
    public this(StringView? city) { City = city; }
}

class User
{
    public ProfileInfo Profile;
    public this(ProfileInfo profile) { Profile = profile; }
}

class Program
{
    static StringView CityOf(User user)
    {
        return user?.Profile?.City ?? "unknown";
    }

    public static void Main()
    {
        let ada = scope User(scope ProfileInfo("Berkeley"));
        let guest = scope User(null);
        Console.WriteLine(CityOf(ada));   // Berkeley
        Console.WriteLine(CityOf(guest)); // unknown
    }
}
