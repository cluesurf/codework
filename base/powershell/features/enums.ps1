enum TrafficLight {
    Red
    Yellow
    Green
}

function Get-NextLight {
    param([TrafficLight]$Light)

    switch ($Light) {
        ([TrafficLight]::Red)    { return [TrafficLight]::Green }
        ([TrafficLight]::Green)  { return [TrafficLight]::Yellow }
        ([TrafficLight]::Yellow) { return [TrafficLight]::Red }
    }
}

Get-NextLight ([TrafficLight]::Red)
Get-NextLight ([TrafficLight]::Green)
Get-NextLight ([TrafficLight]::Yellow)
