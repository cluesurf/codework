set -l value "42"
begin
    set -l value (math $value)
    begin
        set -l value (math "$value * 2")
        echo $value
    end
end
