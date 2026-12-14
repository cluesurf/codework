Add-Type -TypeDefinition @'
using System;
using System.Collections;
using System.Collections.Generic;
using System.Dynamic;

public class JsonBag : DynamicObject {
    private readonly Dictionary<string, string> entries =
        new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);

    public JsonBag(IDictionary source) {
        foreach (DictionaryEntry pair in source) {
            entries[pair.Key.ToString()] = pair.Value?.ToString();
        }
    }

    public override bool TryGetMember(GetMemberBinder binder, out object result) {
        entries.TryGetValue(binder.Name, out var found);
        result = found;
        return true;
    }
}
'@

$bag = [JsonBag]::new(@{ host = 'localhost' })
$bag.host
$null -eq $bag.missing
