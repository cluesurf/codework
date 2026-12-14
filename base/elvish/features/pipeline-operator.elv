use str

fn trim-input { str:trim-space (one) }
fn split-words { str:fields (one) }
fn capitalize-words { each {|w| str:title $w } }

var formatted = (
    put " ada lovelace " | trim-input | split-words | capitalize-words | str:join ' ' [(all)]
)
echo $formatted
