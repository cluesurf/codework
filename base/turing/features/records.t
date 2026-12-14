type Book :
    record
        title : string
        pages : int
    end record

function formatBook (b : Book) : string
    result b.title + " (" + intstr (b.pages) + " pages)"
end formatBook

const sicp : Book := init ("SICP", 657)
put formatBook (sicp)
