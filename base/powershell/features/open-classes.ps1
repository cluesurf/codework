Update-TypeData -TypeName 'System.Int32' `
    -MemberType ScriptMethod `
    -MemberName 'IsEvenNumber' `
    -Value { ($this % 2) -eq 0 } `
    -Force

(4).IsEvenNumber()
(7).IsEvenNumber()
