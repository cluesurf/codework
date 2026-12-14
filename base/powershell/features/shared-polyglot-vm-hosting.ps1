# PowerShell runs directly on the .NET CLR heap alongside C#, F#, and Visual Basic.
$list = [System.Collections.Generic.List[string]]::new()
$list.Add('alpha')
$list.Add('beta')

$list.Count
