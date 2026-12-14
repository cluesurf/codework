module Code exposing (BenchmarkRow, SummaryCard, escapeHtml, renderSummaryCard)


type alias BenchmarkRow =
    { language : String
    , medianMicroseconds : Int
    , peakMemoryKilobytes : Int
    , status : String
    }


type alias SummaryCard =
    { title : String
    , constraint : String
    , rows : List BenchmarkRow
    , codeSnippet : String
    , formula : String
    }


escapeHtml : String -> String
escapeHtml raw =
    raw
        |> String.replace "&" "&amp;"
        |> String.replace "<" "&lt;"
        |> String.replace ">" "&gt;"
        |> String.replace "\"" "&quot;"


renderRow : BenchmarkRow -> String
renderRow row =
    "<tr><td>"
        ++ escapeHtml row.language
        ++ "</td><td class=\"numeric\">"
        ++ String.fromInt row.medianMicroseconds
        ++ "</td><td class=\"numeric\">"
        ++ String.fromInt row.peakMemoryKilobytes
        ++ "</td><td>"
        ++ escapeHtml row.status
        ++ "</td></tr>"


renderSummaryCard : SummaryCard -> String
renderSummaryCard card =
    let
        renderedRows =
            card.rows
                |> List.map renderRow
                |> String.concat
    in
    "<article class=\"benchmark-card\">"
        ++ "<header><h1>"
        ++ escapeHtml card.title
        ++ "</h1><p class=\"constraint\">"
        ++ escapeHtml card.constraint
        ++ "</p></header>"
        ++ "<table class=\"benchmark-table\"><thead><tr>"
        ++ "<th>Language</th><th class=\"numeric\">Median (us)</th>"
        ++ "<th class=\"numeric\">Peak Memory (KB)</th><th>Status</th>"
        ++ "</tr></thead><tbody>"
        ++ renderedRows
        ++ "</tbody></table>"
        ++ "<pre class=\"benchmark-code\"><code>"
        ++ escapeHtml card.codeSnippet
        ++ "</code></pre>"
        ++ "<p class=\"benchmark-math\"><math display=\"block\"><mtext>"
        ++ escapeHtml card.formula
        ++ "</mtext></math></p></article>"
