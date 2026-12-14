var nickname = $nil

fn display-name {|name|
    if (eq $name $nil) {
        put "guest"
    } else {
        put $name
    }
}

put (display-name $nickname) (display-name "") (display-name "Ada")
