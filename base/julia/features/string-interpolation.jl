function format_status(name::AbstractString, unread_count::Int)::String
    return "Hello, $(name) ($(unread_count) unread)"
end

println(format_status("Ada", 3))
