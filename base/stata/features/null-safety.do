mata:
string scalar find_city(string scalar code)
{
    if (code == "BKY") return("Berkeley")
    return("")
}

string scalar resolve_city(string scalar code)
{
    string scalar city
    city = find_city(code)
    return(city != "" ? city : "unknown")
}

resolve_city("BKY")
resolve_city("ZZZ")
end
