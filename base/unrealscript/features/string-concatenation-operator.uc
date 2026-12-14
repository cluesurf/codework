class NameJoiner extends Object;

function string FullName() {
    local string First, Last, Combined;
    First = "Ada";
    Last = "Lovelace";
    Combined = First $ " " $ Last;
    return Combined;
}
