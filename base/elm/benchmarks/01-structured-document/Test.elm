module Test exposing (suite)

import Code exposing (BenchmarkRow, SummaryCard, renderSummaryCard)
import Expect
import Test exposing (Test, describe, test)


sampleCard : SummaryCard
sampleCard =
    { title = "Prime Sieve <N=1000000>"
    , constraint = "count > 0 & error <= 1e-4"
    , rows =
        [ { language = "Rust", medianMicroseconds = 1420, peakMemoryKilobytes = 2048, status = "pass" }
        , { language = "Elm", medianMicroseconds = 4810, peakMemoryKilobytes = 6144, status = "pass" }
        ]
    , codeSnippet = "let ok = x < y && y > 0"
    , formula = "pi(n) ~ n / ln(n)"
    }


suite : Test
suite =
    describe "01-structured-document"
        [ test "escapes angle brackets and ampersands" <|
            \_ ->
                let
                    html =
                        renderSummaryCard sampleCard
                in
                Expect.all
                    [ \output -> Expect.equal True (String.contains "Prime Sieve &lt;N=1000000&gt;" output)
                    , \output -> Expect.equal True (String.contains "count &gt; 0 &amp; error &lt;= 1e-4" output)
                    , \output -> Expect.equal True (String.contains "x &lt; y &amp;&amp; y &gt; 0" output)
                    , \output -> Expect.equal True (String.contains "<td class=\"numeric\">1420</td>" output)
                    ]
                    html
        ]
