module csv
    export format
    function format (x : string) : string
        result x + ","
    end format
end csv

module tsv
    export format
    function format (x : string) : string
        result x + "\t"
    end format
end tsv

put csv.format ("Ada")
put tsv.format ("Ada")
