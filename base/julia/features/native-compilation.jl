# Compile standalone native executable via PackageCompiler.jl:
# julia -e 'using PackageCompiler; create_app("HelloApp", "HelloAppCompiled")'
# ./HelloAppCompiled/bin/HelloApp -> Hello, Ada!

module HelloApp

function julia_main()::Cint
    println("Hello, Ada!")
    return 0
end

end

HelloApp.julia_main()
