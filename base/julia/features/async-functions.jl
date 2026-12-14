function fetch_greeting(name::String)::Task
    return @async begin
        yield()
        "Hello, $(name)!"
    end
end

greeting = fetch(fetch_greeting("Ada"))
println(greeting)
