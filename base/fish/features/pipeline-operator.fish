echo " ada lovelace " \
    | string trim \
    | string split " " \
    | while read -l word
        echo (string upper (string sub -l 1 $word))(string sub -s 2 $word)
    end \
    | string join " "
