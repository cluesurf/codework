rule IsoDateCapturePattern
{
    strings:
        $iso_date = /([0-9]{4})-([0-9]{2})-([0-9]{2})/
    condition:
        // Matches "2026-12-13" with structured year, month, and day groups
        $iso_date and !iso_date[1] == 10
}
