-- Dhall's Prelude Map is represented as List { mapKey : k, mapValue : v },
-- constructed inline from a homogeneous record with built-in `toMap`.
let PortKey = < Http | Https | Ssh >

let portsRecord = { http = 80, https = 443, ssh = 22 }

let portsMap
    : List { mapKey : Text, mapValue : Natural }
    = toMap portsRecord

let lookupPort
    : PortKey -> Natural
    = \(key : PortKey) ->
        merge
          { Http = portsRecord.http
          , Https = portsRecord.https
          , Ssh = portsRecord.ssh
          }
          key

let _ = assert : lookupPort PortKey.Https === 443

let _ = assert : lookupPort PortKey.Ssh === 22

in  { portsMap, lookupPort }
