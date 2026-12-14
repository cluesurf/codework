function http_label --argument-names code
    switch $code
        case 200
            echo "OK"
        case 404
            echo "Not Found"
        case 500
            echo "Server Error"
        case '*'
            echo "other"
    end
end

http_label 200
http_label 418
